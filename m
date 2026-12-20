From: "kelledge" <kelledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.nightfox-nvim: skip Vim polyfill module in require check
Date: Sun, 20 Dec 2026 18:58:13 +0000
Message-ID: <605167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605167
X-GitHub-Login: kelledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nightfox.lib.vim.init` is a polyfill that only gets loaded on Vim (`nightfox/init.lua` requires it when `vim.fn.has("nvim") ~= 1`). It overwrites `vim.log` with a plain table. With neovim 0.13 the require check then fails: `runtime/plugin/autoread.lua` loads `vim._watch`, which calls `vim.log.new(...)` (nil after the overwrite). Requiring the module standalone inside neovim is not meant to work, so it is added to `nvimSkipModules`.

At runtime on neovim 0.13, `:colorscheme carbonfox` works with no errors (headless check); the plugin never loads this module under neovim.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Built `vimPlugins.nightfox-nvim` (`nix build -f . vimPlugins.nightfox-nvim`), require check passes.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605167
base-commit: f4dcdba60c8f25a1ad9ca2b7c3fb1bdc46a85def
