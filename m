From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Sun, 07 May 2017 21:21:49 +0000
Message-ID: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

An attempt to build a Haskell project with less than 100 transitive dependencies using ghcjsHEAD exhausts available inodes on a filesystem with 3.2M of them allocated. An eventually successful attempt to salvage the build involved invoking `nix-store --optimise` during the build which reported:

```
$ nix-store --optimise
414.39 MiB freed by hard-linking 1554289 files
```

on a freshly optimised system.

I will try to get more precise measurements tomorrow but wanted to check first if this is perhaps a known issue.
Building with ghc8.0.2 doesn't appear to exhibit the same issue although for ghc8.0.2 I get packages out of binary cache, unlike with ghcjs which requires compiling everything.

### Steps to reproduce

N/A atm.

## Technical details

Built on top of a162c6c828 with few custom commits not related to haskell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25595
