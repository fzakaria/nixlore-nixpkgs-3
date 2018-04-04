From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Programs can't resolve .local domains.
Date: Wed, 04 Apr 2018 07:25:49 +0000
Message-ID: <38420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38420
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Programs installed by nix can't resolve .local domains. I noticed this first with firefox but I also tested with opera (package has some permissions issues btw) and ping from inetutils. I opened a [bug report](https://bugzilla.mozilla.org/show_bug.cgi?id=1439780#c38) on the firefox bugtracker which has some more info on why exactly it doesn't work. Note the resolution works for anything not installed by nix.


### Steps to reproduce

1. Install a program that does DNS resolution through nix on non-nixos.
2. Try to access a .local domain on your local network.

## Technical details

`nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7-1-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(toonn): `"nixpkgs-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/home/toonn/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38420
