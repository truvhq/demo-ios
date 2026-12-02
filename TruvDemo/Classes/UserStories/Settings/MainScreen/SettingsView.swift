//
//  SettingsView.swift
//  Truv Demo
//
//  Created by Иван Беркут on 11.02.2024.
//

import SwiftUI

struct SettingsView: View {

    @ObservedObject var viewModel: SettingsViewModel

    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                KeysWarningView()
                    .padding(.horizontal, 16)
                makeConfigurationsTitleView()
                makeSelectionView()
            }
        }
    }

    private func makeConfigurationsTitleView() -> some View {
        Text(L10n.configurations)
            .font(.headline)
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
    }

    private func makeSelectionView() -> some View {
        SettingsProfileSelectionView(dataItem: viewModel.selectionViewDataItem)
            .animation(.easeIn, value: viewModel.selectionViewDataItem.items)
    }
}

struct KeysWarningView: View {
    var body: some View {
        Label(L10n.keysWarning, systemImage: "exclamationmark.triangle.fill")
            .font(.footnote)
            .foregroundColor(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(Color.orange.opacity(0.2))
            .cornerRadius(8)
    }
}
