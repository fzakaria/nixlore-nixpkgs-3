From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-1.nix fails to be built on nixos-unstable-small
Date: Tue, 19 Jun 2018 21:16:56 +0000
Message-ID: <42276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42276
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Called it `stage-1.nix` because I don't really know what package it is and that it looked similar to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix.

Don't really know why it fails to build though the questionable output to me `not an ELF executable`, `Couldn't satisfy dependency ld-linux-x86-64.so.2`, and `libssl.so.1.0.0: cannot open shared object file: No such file or directory`.

Output: https://pastebin.com/raw/Tizv6j7d
`debec6d` is the commit SHA after reverting so that I could isolate the logs.
```
debec6dd117fa8de91535c3b426abd02cfa2ddf8 Revert "inkscape: work around ARGMAX limit"
a5cd4b26851734a6d49b097d8d4da69b9b51d4a0 deepin.deepin-terminal: 2.9.2 → 3.0.0
8e786a5a6ca772601a04967749111fdfcd2d93b8 Merge pull request #42232 from mnacamura/lf-darwin
```


### Steps to reproduce
```
git clone https://github.com/NixOS/nixpkgs.git tmp
cd tmp
git checkout a5cd4b26851
git revert 1f8f89d
nixos-rebuild -I nixpkgs=. test
```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.49, NixOS, 18.09.git.b348421 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre143553.a5cd4b26851"`
 - channels(yin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42276
