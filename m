From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Improvements to handing vim and vim plugins
Date: Sun, 29 Jun 2014 00:26:18 +0000
Message-ID: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request consists of following:
- Made vimPlugins discoverable by nix-env (just like #2984)
- Plugins are moved from `vim-plugins` into `share/vim-plugins` and added to `pathsToLink` (in analogy to `share/emacs`)
- Added apropriate system vimrc, that populates runtimepath with all the plugin directories, according to NIX_PROFILES. This automatically enables plugins from `systemPackages` and from all the profiles installed by nix-env. The latest profile overrides earlier. I.e. you can install different version of plugin in user profile that in system. (This is included only in vim_configurable)
- Removed `wrapVim` packages. It doesn't work well. And also it only adds `vimrc`, what's wrong with `environment.etc."vimrc".text` ? (this makes smaller number of vim versions needed, which is a good thing according to #2808) 
- Added few vim plugins: `colorsamplerpack` (nice color schemes), `yankring`, `ctrlp`, `vim-a`, those are super-useful and are packaged at least in archlinux, also they do not update very frequently. So I feel it's ok to add them to repository.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3122
base-commit: 79aaef4846de5486ff94f36ba729abc09299f8d6
