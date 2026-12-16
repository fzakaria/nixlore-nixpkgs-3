From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.nix-nvim: init at 0-unstable-2026-12-15
Date: Wed, 16 Dec 2026 14:18:47 +0000
Message-ID: <603214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603214
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216141847.TfEXkfEc0_JoxTOae8KwC9K3PTFYUmGq2ctsWy0gBaM@z>

This adds [nix.nvim](https://github.com/sergioia-dev/nix.nvim), a Neovim plugin that integrates `nix develop`, `nix shell`, and `nix build` through a single `:Nix` command and refreshes environment variables and LSP clients afterwards.

The plugin is pure Lua, has no build inputs beyond `nix` on `PATH` at runtime, and is not published to luarocks, so it is added to `vimPlugins` through the generated `vim-plugin-names` list (`vim-plugins-updater add "sergioia-dev/nix.nvim"`); no override is needed. Upstream has no release tags, so the version is `0-unstable-2026-12-15` pinned to the current commit.

Smoke test:

```
nix build .#vimPlugins.nix-nvim
nvim --headless -u NONE --cmd "set rtp+=$PWD/result" -c "runtime plugin/nix-develop.lua" -c "lua print(vim.fn.exists(':Nix'))" -c "qa!"   # 2
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
Assisted-by: pi (deepseek-flash) — the plugin entry and this description were drafted with an LLM based on my own upstream repository (`sergioia-dev/nix.nvim`) and reviewed by me; the build and the Neovim smoke test above were run locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603214
base-commit: 49e307ef0493ba027bf74c154b84fbb6d287eb69
