From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python27Packages.protobuf3_2 fails on nixos-17.09
Date: Sat, 11 Nov 2017 18:00:14 +0000
Message-ID: <31533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31533
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At least `python27Packages.protobuf3_2` fails to build on branch `nixos-17.09`. The breakage was introduced with 6566d0a1a2615101e3f167fd8cafd06395495683 by @vcunat.


### Steps to reproduce

```bash
git checkout 6566d0a1a2615101e3f167fd8cafd06395495683
nix-build -A python27Packages.protobuf3_2 # fails

git checkout 6566d0a1a2615101e3f167fd8cafd06395495683^
nix-build -A python27Packages.protobuf3_2 # builds
```

## Technical details

* System: `17.09.git.83e8d56 (Hummingbird)`
* Nix version: `1.11.15`
* Nixpkgs version: `17.09.git.ec375ec0ef`
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31533
