From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.crazy-coverage-nvim: init at 2.4.0
Date: Mon, 28 Dec 2026 14:01:42 +0000
Message-ID: <608500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608500
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Adds [crazy-coverage.nvim](https://github.com/mr-u0b0dy/crazy-coverage.nvim), a Neovim plugin for displaying code coverage inline: parses cobertura/lcov/gcov/llvm/tarpaulin/python-coverage formats, renders hit counts and highlights uncovered lines, with neo-tree/nvim-tree integration.

- Generated entry via `vim-plugins-updater add "mr-u0b0dy/crazy-coverage.nvim"`.
- No overrides needed: all requires are the plugin's own `crazy-coverage.*` modules; the coverage toolchain binaries (`lcov`, `llvm-profdata`/`llvm-cov`, ...) are per-format user tools invoked at runtime, not build dependencies.

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.crazy-coverage-nvim` (neovimRequireCheckHook passes)
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608500
base-commit: c4761e97a7a1219b83355ea42658cecc5f6d9b40
