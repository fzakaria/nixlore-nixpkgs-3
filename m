From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Mon, 11 Sep 2017 12:15:29 +0000
Message-ID: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description / Steps to reproduce

When `nixos-rebuild`ing as user on latest unstable, I get

```
building Nix...                                                     
building the system configuration...                                
Error in tempdir() using /run/user/1000/nix-build.XXXXXX: Parent directory (/run/user/1000) does not exist at /nix/store/cg6yr2rfsv0mkzk8l57znrvv73gsi6ix-nix-1.11.14/lib/perl5/site_perl/5.24.2/x86_64-linux-thread-multi/Nix/Utils.pm line 45.
```

Using `sudo nixos-rebuild build` works.

## Technical details

* System: 17.09.git.96457d2 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "18.03pre114421.799435b7ca"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29234
