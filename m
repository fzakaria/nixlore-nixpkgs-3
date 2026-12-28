From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] markdown-plus.nvim: init at 2.3.0-1 (luaPackages + vimPlugins)
Date: Mon, 28 Dec 2026 13:35:53 +0000
Message-ID: <608491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608491
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133553.cRzKo0E6OyhHNd6xWcXl_iohrLGhzT6VqcxbyF-Q9MM@z>

## Things done

Adds [markdown-plus.nvim](https://github.com/YousefHadder/markdown-plus.nvim), a full Markdown editing experience for Neovim (footnotes, callouts, code blocks, TOC, lists, ...). 302 stars, actively maintained (latest release v2.3.0).

- Packaged via the LuaRocks route per the docs (upstream publishes rockspecs under the `yousefhadder` namespace, current at 2.3.0-1):
  - `luarocks-packages-updater add markdown-plus.nvim` → CSV + generated-packages.nix
  - added to `luarocksPackageNames` in `luaPackagePlugins.nix` → exposed as `vimPlugins.markdown-plus-nvim`
- No overrides needed: the external requires (`plenary`, `mini.pairs`) are guarded by the plugin's health check / appear only in comments, and the require check passes on the shipped modules.

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.markdown-plus-nvim` green
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608491
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
