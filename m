From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Thu, 12 May 2016 11:13:21 +0000
Message-ID: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using my `config.nix`:

``` nix
    myowncloudclient = pkgs.stdenv.lib.overrideDerivation pkgs.owncloudclient (oldAttrs: {
      name = "owncloud-client-2.1.1";

      configurePhase = ''
      mkdir build
      cd build
      cmake -DBUILD_WITH_QT4=on \
      -DCMAKE_INSTALL_PREFIX=$out \
      -DCMAKE_BUILD_TYPE=Release \
      ..
      '';
    });
```
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Close #15130

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15406
base-commit: e05dd52f3dc7c6a1c7d629ae5d68d24bfabaafa5
