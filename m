From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] presenterm.nvim: init at 1.5.0-1 (luaPackages + vimPlugins)
Date: Mon, 28 Dec 2026 13:37:02 +0000
Message-ID: <608492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608492
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133702.rIjTxQ5uuFwFp1caiIKK7aX6hIrJG_vyd-fOqDXRhmI@z>

## Things done

Adds [presenterm.nvim](https://github.com/Piotr1215/presenterm.nvim), a Neovim integration for the [presenterm](https://github.com/mfontanini/presenterm) terminal presentation tool (live slide preview, navigation, snippet execution).

- Packaged via the LuaRocks route per the docs (upstream publishes rockspecs under the `piotr1215` namespace):
  - `luarocks-packages-updater add presenterm.nvim` → CSV + generated-packages.nix (current rock: 1.5.0-1; upstream's latest GitHub release is v1.6.0 and will be picked up by the lua updater once published to luarocks)
  - added to `luarocksPackageNames` in `luaPackagePlugins.nix` → exposed as `vimPlugins.presenterm-nvim`
- `runtimeDeps` override for the `presenterm` binary the plugin shells out to.

Related: nix-community/home-manager#10357 (`programs.presenterm` module) and nix-community/stylix#2604 (`targets.presenterm`) build on this plugin.

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.presenterm-nvim` and `.#luaPackages.presenterm-nvim` green; require check passes
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608492
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
