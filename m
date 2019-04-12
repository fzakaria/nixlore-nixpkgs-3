From: "michaelochurch" <michaelochurch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation on Docker image (derived from ubuntu:18.04) does not set NIX_PATH
Date: Fri, 12 Apr 2019 18:49:51 +0000
Message-ID: <59370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59370
X-GitHub-Login: michaelochurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Version is 2.2.1. It's in a docker container derived from `ubuntu:18.04`.

I can't run a number of the nix-related calls (e.g. `nix-env` to install Obsidian's obelisk project) because `$NIX_PATH` is not properly set. I don't know what it's supposed to be set to, and I believe other things are not being properly set up by the installation script. 

### Steps to reproduce

Installation is from source, because other modes of installation ran in to the same problem. I run `bootstrap.sh` (even though I believe it's not needed), then `./configure`, then `make` and `make install`. 

## Technical details

```
root@b99e6c4f2829:/nix-2.2.1# nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59370
