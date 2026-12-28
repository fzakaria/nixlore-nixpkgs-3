From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.sshfs-nvim: init at 2.1.1
Date: Mon, 28 Dec 2026 13:32:45 +0000
Message-ID: <608483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608483
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133245.FKZ121fw2_5RhcZeHyehQWZIlHTf9TzlnnAp_XO31yg@z>

## Things done

Adds [sshfs.nvim](https://github.com/uhs-robert/sshfs.nvim), a Neovim SSHFS/SSH integration: mounts hosts from `~/.ssh/config` with ControlMaster-based auth, multi-mount support, and auto-detected picker integrations (snacks/telescope/fzf-lua/mini/oil/yazi/nnn/ranger/lf/neo-tree/nvim-tree/netrw).

- Generated entry via `vim-plugins-updater add "uhs-robert/sshfs.nvim"`.
- `runtimeDeps` override for the `sshfs` binary (checked by the plugin's `:checkhealth sshfs`).
- Not to be confused with the already-packaged `remote-sshfs-nvim` (nosduco) — a distinct plugin from a different author with a different architecture (SSH-first ControlMaster auth, multi-mount, zero Lua dependencies).

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.sshfs-nvim` (neovimRequireCheckHook passes for all `sshfs.*` modules)
- Consecutive build succeeded? yes
- Tested basic functionality? yes — in daily use via a local flake input packaging of the same revision

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608483
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
