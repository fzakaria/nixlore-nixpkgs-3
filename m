From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.lua-mode fails to build
Date: Thu, 09 Jan 2020 10:48:49 +0000
Message-ID: <71948.c572505840@nixpkgs.nixlore.dev>
In-Reply-To: <71948@nixpkgs.nixlore.dev>
References: <71948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71948#issuecomment-572505840
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, I have GC'd my nix store, ran `nix build` against the below code and got the following:

|| Melpa Stable | Melpa Unstable |
|--|--|--
|**Nix unstable**| :heavy_check_mark:   | :heavy_check_mark:  |
|**Nix 19.09**| :heavy_check_mark:  |:x:  |

that is, I cannot build `lua-mode` only with the latest **nixos 19.09** branch using **melpa unstable**.

```nix
let

  unstable = {
    name = "nixos-unstable-2020-01-09";
    url = https://github.com/nixos/nixpkgs/archive/47cd3b52220dbe8fec71f6140bc2379eddd3c1b3.tar.gz;
    sha256 = "1mvrsv45r7xfka8v645css9idhvmjq9y5rcri2wdc6zvmak09s04";
  };

  nixos-19_09 = {
    name = "nixos-19.09-2020-01-09";
    url = https://github.com/nixos/nixpkgs/archive/9175907322ef1f8acf8289534c2462c92db886ce.tar.gz;
    sha256 = "0hfia5mgk3l4pbxixj8qxwva62hl52qlz5h5qya8x6yqdrrp5v10";
  };

in

# with import (builtins.fetchTarball unstable) {};
with import (builtins.fetchTarball nixos-19_09) {};

  pkgs.emacsPackagesNg.emacsWithPackages (
    epkgs: (
      # with epkgs.melpaStablePackages;
      with epkgs.melpaPackages;
      [
        lua-mode
    ]))

```

Output of `nix build`:

```
building '/nix/store/pr5xl7yzgvlwhgrh8kak2wb58qxd4ch1-source.drv'...
hash mismatch in fixed-output derivation '/nix/store/lj9l6grfbh1d5pxs1kccbnsk6snmb4q4-source':
  wanted: sha256:1iw0z6dxd1nwjmlgy800xd2pgv40f798j831ca1hh3pbai5f84zm
  got:    sha256:0vbg0p1607xgv1k1h7avzi5axi3yar1nk26j7w9xy2i8cdfap0y0
cannot build derivation '/nix/store/02qvvf6y4zknaf19jqgz6nzln0d8ikaz-emacs-lua-mode-20191015.733.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/apm4cb3ciw4c3y6xw3h46vg184xzszfa-emacs-with-packages-26.3.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/apm4cb3ciw4c3y6xw3h46vg184xzszfa-emacs-with-packages-26.3.drv' failed

```

The `lua-mode` archive that is being downloaded is https://github.com/immerrr/lua-mode/archive/52cc3e465a2d35dbcbad8a87fd5fe548840f5822.tar.gz
