From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.nvim-prose: init at 0-unstable-2026-11-12
Date: Mon, 28 Dec 2026 13:35:01 +0000
Message-ID: <608489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608489
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133501.g_8lRuH204PS-wgByIfzh3eywk60YvdIcS_DAQRuN6M@z>

## Things done

Adds [nvim-prose](https://github.com/skwee357/nvim-prose), a word count and reading-time plugin for Neovim with an optional lualine integration.

- Generated entry via `vim-plugins-updater add "skwee357/nvim-prose"`.
- `nvimSkipModules` override for `lualine.components.prose_*`: these optional lualine components extend `lualine.component` at the top level and cannot be required without lualine-nvim on the runtimepath (same pattern as `slimline-nvim`).

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.nvim-prose` (require check passes with the two optional modules skipped)
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608489
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
