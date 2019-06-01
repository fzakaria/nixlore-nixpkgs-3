From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RMariaDB fails to build
Date: Sat, 01 Jun 2019 16:48:14 +0000
Message-ID: <62412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62412
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  pkgs = import <nixpkgs> {};
  inherit (pkgs) mkShell rstudioWrapper rPackages;

  myR = selector: rstudioWrapper.override { packages = selector rPackages; };
  rStuff = myR (p: with p; [
    RMariaDB
    DBI
    ]);
in
  mkShell {
    name = "woo-science";
    buildInputs = [
      rStuff
      ];
    }
```
```
$ nix-shell r.nix
these derivations will be built:
  /nix/store/apb31splragc1whl41vn8d9q9i12d63z-r-RMariaDB-1.0.6.drv
  /nix/store/xl7ws8sis4hdwmlqcsyhnybbgspwfc2r-RStudio-1.1.463-wrapper.drv
building '/nix/store/apb31splragc1whl41vn8d9q9i12d63z-r-RMariaDB-1.0.6.drv'...
unpacking sources
unpacking source archive /nix/store/17z2bvq52d8vif9n13rbjydbq22n7ii4-RMariaDB_1.0.6.tar.gz
source root is RMariaDB
setting SOURCE_DATE_EPOCH to timestamp 1525638089 of file RMariaDB/MD5
patching sources
configuring
building
running tests
installing
* installing *source* package 'RMariaDB' ...
** package 'RMariaDB' successfully unpacked and MD5 sums checked
sh: ./configure: not found
Warning in system(cmd) : error in running command
ERROR: configuration failed for package 'RMariaDB'
* removing '/nix/store/vm6rsq19idm4v0zwsplb2j7mdsqicp8n-r-RMariaDB-1.0.6/library/RMariaDB'
builder for '/nix/store/apb31splragc1whl41vn8d9q9i12d63z-r-RMariaDB-1.0.6.drv' failed with exit code 1
cannot build derivation '/nix/store/xl7ws8sis4hdwmlqcsyhnybbgspwfc2r-RStudio-1.1.463-wrapper.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xl7ws8sis4hdwmlqcsyhnybbgspwfc2r-RStudio-1.1.463-wrapper.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62412
