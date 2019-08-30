From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Specifying VIM plugins using strings is deprecated, found "vim-airline", "vim-airline-themes" as strings.
Date: Fri, 30 Aug 2019 07:35:17 +0000
Message-ID: <67750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67750
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In my package list, I have 
      vimPlugins.vim-airline
      vimPlugins.vim-airline-themes

Both works well no issues so far
Recently starting from a few days back I start getting the warning on
```sh
nixos-rebuild switch --upgrade

unpacking channels...
building Nix...
building the system configuration...
trace: warning: mudrii profile: Specifying VIM plugins using strings is deprecated, found "vim-airline", "vim-airline-themes" as strings.

updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for mudrii...
setting up tmpfiles
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add packages vimPlugins.vim-airline and vimPlugins.vim-airline-themes
2. Run nixos-rebuild switch --upgrade

Note: Maybe other vimPlugins are affected didn't try.

**Expected behavior**
No worrying or solution to be provided

**Metadata**

`nix run nixpkgs.nix-info -c nix-info -m`

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173408.bd6ba87381e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173408.bd6ba87381e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

What is the solution for VIM plugins using strings is deprecated? Can't find any documentation or referance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67750
