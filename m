From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC & LLVM versions
Date: Thu, 13 Dec 2018 16:51:14 +0000
Message-ID: <51952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51952
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are at least two places where llvmPackages defined: in compiler (ghc) definition
 and in per-compiler package configuration. They may be different by accident.

For example `self.llvmPackages` and `self.ghc.llvmPackages` may be different:
in https://github.com/NixOS/nixpkgs/blob/8e11a25d5f58bc40d90578f767140ae3bff3beaf/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix LLVM is set to version 5, while each GHC version has LLVM version defined in another place.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51952
