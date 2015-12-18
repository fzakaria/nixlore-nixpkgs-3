From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add shell env to buildHex packages.
Date: Fri, 18 Dec 2015 22:59:06 +0000
Message-ID: <11818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11818
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds erlangPackages.${name}.env, which is usable to launch a shell
with the package and it's dependencies like this:

```
nix-shell -A erlangPackages.lager.env
```

This required:

1) refactoring buildHex to become a fixed-point function,
2) moves output of a package into $out/${name},
3) introduces erlEnv (buildEnv, which links in package and it's deps
   into one directory - a super-simple plagiarization of
   haskellPackages.compiler.ghcWithPackages) and
4) shell function producing a un-buildable derivation to be used by
   nix-shell

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11818
base-commit: b3b7f9f37f8c134aa22b66ec6a0a1d555f1638bb
