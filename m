From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdistTarball requires all dependencies to be built, but this is not necessary
Date: Tue, 14 Aug 2018 10:52:17 +0000
Message-ID: <45020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45020
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.haskell.lib.sdistTarball` overrides a package's derivation to have a build phase that simply calls `./Setup sdist`. However, all build inputs are retained, but these are not necessary. The current behavior means that `sdistTarball` cannot complete until all dependencies are built, but if you only need the tarball this delays the build.

I believe we can just add the following:

```nix
 configurePhase = ":";
 buildInputs = [];
 propagatedBuildInputs = [];
```

to `sdistTarball`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45020
