From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: many qt apps crash on launch??
Date: Thu, 01 Mar 2018 15:51:39 +0000
Message-ID: <36173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36173
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems to be due to the 5.10.1 update, but I haven't personally checked if reverting that resolves the issue.

* lxterminal: #36160 
* VirtualBox gui
* okular
* snowman

... Probably most of them?

### Steps to reproduce

Using recent master:
```
$ nix run -f https://github.com/NixOS/nixpkgs/archive/798fb575c23d3f457fccfdf1e1e6b126894bd26e.tar.gz okular -c okular
zsh: segmentation fault (core dumped)  nix run -f  okular -c okular
$ # :(
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.6, NixOS, 18.03.git.77cf44f (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0dtz6016_e761dc3`
 - channels(will): `"allvm, nixos-1609-16.09.1943.25f4906da6, unstable-18.03pre129076.831ef4756e3"`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36173
