From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim ftplugins like vimtex not working with "native" plugin manager
Date: Sun, 23 Dec 2018 09:43:34 +0000
Message-ID: <52722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52722
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is some weirdness going on that causes the plugins loaded by the native pluginmanager to be loaded after the default filetype plugins. Other package managers will load it before that. Because of that, vimtex won't work (https://github.com/lervag/vimtex/issues/586).

I've created an upstream issue for this: https://github.com/neovim/neovim/issues/9390

### Steps to reproduce

Try to install vimtex with the native plugin manager, open a `.tex` file and observe that none of the vimtex commands are loaded and `:scriptnames` shows vimtex being loaded after the default `tex.vim`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52722
