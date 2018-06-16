From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zotero is broken in unstable
Date: Sat, 16 Jun 2018 20:00:56 +0000
Message-ID: <42110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42110
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ zotero
XPCOMGlueLoad error for file /nix/store/d3kg83dhrn9w4jsv5nxww3kkvnp7gpn0-zotero-5.0.35.1-pkg/data/libxul.so:
libX11-xcb.so.1: cannot open shared object file: No such file or directory
Couldn't load XPCOM.
```


### Steps to reproduce
Launch zotero

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.12-rt5, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre142796.4b649a99d84, nixos-1803-18.03.132684.f3c913d466f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

`nix-env -iA nixos-1803.zotero; zotero` -> works
`nix-env -iA nixos.zotero; zotero` -> not working

Maybe I will try fixing this when I have time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42110
