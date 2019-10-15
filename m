From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackage.blas-ffi: wrong dependency of blas package
Date: Tue, 15 Oct 2019 13:18:29 +0000
Message-ID: <71182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71182
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The package `nixpkgs.haskellPackage.blas-ffi` has an Pkgconfig dependency to `pkgs.blas` 
([PkgConfig-Depends: blas](https://hackage.haskell.org/package/blas-ffi-0.1/blas-ffi.cabal)). But the dependency which gets injected is `pkgs.haskellPackage.blas`, which of course results in a failing build.

I used `pkgs.openblas` to make it kinda work. The author said, there are functions still missing. Anyway I'm not an expert here, maybe somebody else knows more about the way on how to use `blas` implementations and link them properly. 

[Here](https://github.com/mrVanDalo/haskell-lapack-nixos/blob/master/default.nix#L4) is my repository where I fiddled around with that topic. Originally I tried to fix `pkgs.haskellPackages.lapack`.

**Expected behavior**
`pkgs.haskellPackages.blas-ffi` should depend on `pkgs.blas` or `pkgs.openblas` (or maybe another blas implementation).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - haskellPackage.blas-ffi
  - haskellPackage.lapack
```

**Links**
* #42780 might be related to that issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71182
