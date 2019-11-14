From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?programs.zsh.syntaxHighlighting_incorrect_behaviour_with_=C2=B4?= =?utf-8?q?set_-o_vi=C2=B4_or_vi_plugin_installed?=
Date: Thu, 14 Nov 2019 10:47:10 +0000
Message-ID: <73386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73386
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While I type in insert mode syntax highlighting won't appear. If I press esc to enter normal mode or press backspace to delete a char, keywords get highlighted as expected. vi-mode is not mandatory we could achieve the bug with `$ set -o vi`

**To Reproduce**
Steps to reproduce the behavior:
Have this config: 
```nix
programs.zsh = {
  enable = true;
  syntaxHighlighting.enable = true;
  ohMyZsh = {
    enable = true;
    plugins = [ "vi-mode" ];
  };
};
```
1. start typing for example: `$ sudo nixos-reb`. The line won't have any colors to it till...
2. press backspace, or enter normal mode

**Expected behavior**
Syntax gets refreshed.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.10, NixOS, 19.09.1223.cb2cdab7136 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136, nixos-unstable-20.03pre200231.7827d3f4497"`
 - channels(kazimazi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73386
