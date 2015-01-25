From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmGeneral links against the wrong llvm
Date: Sun, 25 Jan 2015 01:05:41 +0000
Message-ID: <5945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5945
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the most up-to-date released llvm-general package links against llvm-3.4, but as nixpkgs' default llvm is llvm-3.5 it can't build. Changing line [1641](https://github.com/NixOS/nixpkgs/blob/b96edd41a51491317e5522967b1d353dff57d2e5/pkgs/top-level/haskell-packages.nix#L1641) 

```
-llvmGeneral = callPackage ../development/libraries/haskell/llvm-general { llvmConfig = pkgs.llvm; };
+llvmGeneral = callPackage ../development/libraries/haskell/llvm-general { llvmConfig = pkgs.llvmPackages_34.llvm; };
```

is all that's required to patch it until the llvm-general package catches up to llvm-3.5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5945
