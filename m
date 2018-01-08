From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithHoogle fails with only null dependencies
Date: Mon, 08 Jan 2018 02:24:18 +0000
Message-ID: <33592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33592
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `ghcWithHoogle`, passing only null dependencies, it will crash with
```
error: value is null while a set was expected, at /nix/store/v8s18h7r1fxmajdzn0f1ybpyl7m2c1di-nixos-17.09.2138.48bf1f43cd/nixos/pkgs/development/haskell-modules/hoogle.nix:73:43
```
Example failure:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.haskellPackages.ghcWithHoogle (p: with p; [base bytestring])
```
Example success:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.haskellPackages.ghcWithHoogle (p: with p; [base bytestring text])
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33592
