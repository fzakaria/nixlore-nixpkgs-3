From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-install: missing libgmp.so
Date: Thu, 16 Mar 2017 16:18:22 +0000
Message-ID: <23953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23953
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ cabal --version

cabal: error while loading shared libraries: libgmp.so.10: cannot open shared object file: No such file or directory
```
### Steps to reproduce
```
$ nix-env -i cabal-install

$ cabal --version
```
## Technical details
```

$ nix-env -q | grep cabal-install

cabal-install-1.24.0.2

```
* System:
```
$ nixos-version

17.09pre102667.2839b10 (Hummingbird)
```
* Nix version:
```
$ nix-env --version

nix-env (Nix) 1.11.7
```
* Nixpkgs version:
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.nixpkgsVersion'

"17.09pre102667.2839b10"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23953
