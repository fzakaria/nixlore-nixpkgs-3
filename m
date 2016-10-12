From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 16:38:44 +0000
Message-ID: <19470.c253267309@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253267309
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, interestingly, cherry-picking your PR into a34ec1517fc76dca1d3aa1cd3f04a04ef4109753 breaks even earlier:

```
building path(s) ‘/nix/store/gswn4jv4ri18lkr3b0qjkn52npv6dfva-pkg-config-0.29’
unpacking sources
unpacking source archive /nix/store/w3y63q62a4y99m9j51zx05acspw1wxkq-pkg-config-0.29.tar.gz
source root is pkg-config-0.29
setting SOURCE_DATE_EPOCH to timestamp 1443362896 of file pkg-config-0.29/glib/glib/glib.rc
patching sources
applying patch /nix/store/f4bvwqvj0y3z6blvh0knz71a8yq1c45p-requires-private.patch
patching file main.c
Hunk #1 succeeded at 613 (offset 11 lines).
configuring
fixing libtool script ./glib/ltmain.sh
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/gswn4jv4ri18lkr3b0qjkn52npv6dfva-pkg-config-0.29 --with-internal-glib 
checking for a BSD-compatible install... /nix/store/f5ib07srb9viqmfj795h2xb6dq3ykan7-bootstrap-tools/bin/install -c
...
checking for libiconv_open in -liconv... no
checking for iconv_open in -liconv... no
configure: error: *** No iconv() implementation found in C library or libiconv
configure: error: ./configure failed for glib
builder for ‘/nix/store/mwrdscngfi1dg4ib0a632ikchpry0nkx-pkg-config-0.29.drv’ failed with exit code 1
building path(s) ‘/nix/store/qrbs2ng3v0dcfwk354fsx1d2v8969m26-autoconf-2.69’
cannot build derivation ‘/nix/store/637l17k8rycxc6ddifhc92888myhs267-cmake-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yhx5ibav48zvd6hmr7xpgnd80d35sicr-ncurses-5.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4lrvwj54k8fd13c4j9gwkpas97pz389h-Libsystem-osx-10.9.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m5akc178wka7fn462znw6i9k8biads2y-clang-3.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v19xz89cb4n0bvy47l2cms457qz03rss-libc++-3.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zjg0jdwb2j1lavyxrpaxhqbm84kl510m-libc++-3.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/71vq212cbvlhnkbfml8lnnmnc5mvlxfp-libc++abi-3.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xnil68rb6g1mgqn0rnzl0yjxr077p26w-libc++abi-3.7.1.drv’: 1 dependencies couldn't be built
killing process 86527
cannot build derivation ‘/nix/store/lplv361xy3gpr80y03c17j0vgxh7gqlx-llvm-3.7.1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/q4vdzyb23rpf7g84daz1vpsnkvfy63p5-bison-3.0.4’
cannot build derivation ‘/nix/store/isin5cyfhk0m86r7ifc45isis08a8b27-cctools-port-877.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v38azgwb6icgjp13jn9dlnn7mq2r064b-cctools-port-877.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/j93m4vdid4r099i921whdq2y31prvmxx-clang-wrapper-3.7.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i2ignlmvgw4m5dfrlm76mgjy11mxqnfp-double-conversion-2.0.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gx78dxdqafal6cc39kgbdgs2xcf5spql-libsecurity_apple_csp-osx-10.7.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bhiwd29d8yvkkirb35m239vy6gmzpsrp-libsecurity_utilities-osx-10.7.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5vw106ziml99y2gpvfc7si8s9phqm34d-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vjvd2wd2148ipnkishnj916wzd1ixp16-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/w7br40425347fp0mzncmb76w95qf35l7-python-2.7.12.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5507nv3px0kb4f8hrfvn10p5k9sizwjk-python-curses-2.7.12.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/q0faa35iha1bbw6445wphpg8bnsmj6if-python-readline-2.7.12.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ga368b71gcybvzhjx4x0ds9nc6wz91xx-python-sqlite3-2.7.12.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3jf5sfdzkgckvaacs6baamxkkqs54f0z-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1l9p7fg9af2lvwki523pfv8rvhcqrmhl-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8sqhsj4ak71wz4a8nym1sppxd358f0h0-stdenv-darwin-boot-4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xdybbxcv3pgs1z3gx8yzf4nh0hks3hl6-stdenv-darwin.drv’: 1 dependencies couldn't be built
killing process 86533
cannot build derivation ‘/nix/store/hbnq4w0dkipfz22wqnrink3731jhyfvx-meta-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hbnq4w0dkipfz22wqnrink3731jhyfvx-meta-env.drv’ failed
```
