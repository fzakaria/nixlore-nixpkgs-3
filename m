From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build tendermint in darwin
Date: Thu, 08 Aug 2019 02:52:59 +0000
Message-ID: <66307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66307
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With and without sandbox:
```shell
$ nix-build -A tendermintthese derivations will be built:
  /nix/store/6czsxshkicfpcpyfwhlwqf542cz159ca-xcbuild-0.1.2-pre.drv
  /nix/store/2mf4lyy8j2pby0hi9n69adv2vl0b77in-xcodebuild-0.1.2-pre.drv
  /nix/store/5fmq3pfnkvy4zx7l74afkgmlqw7hfjrl-hook.drv
  /nix/store/zxs2hzrsraxa153c83ncbxq6a1k5iq50-developer_cmds-osx-10.11.6.drv
  /nix/store/sxb8q6pkj5s8a67w26pzrsy1pwndklgs-Librpcsvc-osx-10.11.6.drv
  /nix/store/mhlv7bcfnbjqmdzglc9835ldbhfzwyks-system_cmds-osx-10.11.6.drv
  /nix/store/2zah75q4jxay3p4v571cgh3h7aaal5wk-sysctl-1003.1-2008.drv
  /nix/store/hk9zdgzdjkiiglkrsav97n707kjrxv3a-libutil-osx-10.12.6.drv
  /nix/store/kpk5x5l7ggdcvjzbk61h4x2py1dzp20j-top-osx-10.11.6.drv
  /nix/store/siz5fhhld1pn82rw1y84bcs1p3ja1py9-top-1003.1-2008.drv
  /nix/store/q2n1985lim6dccsfx0sryznb8nrp1lm4-procps-1003.1-2008.drv
  /nix/store/yrykxc77s9ff6nh5vljvpl63m81axdlz-go-1.12.7.drv
  /nix/store/7fm39sskzabjphw63g2h2lzbwslha7h6-tendermint-0.32.2-go-modules.drv
  /nix/store/zwjqak76hzyynwnvlahamamd360h3n8v-tendermint-0.32.2.drv
building '/nix/store/6czsxshkicfpcpyfwhlwqf542cz159ca-xcbuild-0.1.2-pre.drv'...
unpacking sources
unpacking source archive /nix/store/4p6f5sgr128phnh2jzn1436h6krijvz2-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/69in1slwg74lqz3lzz15jbrck2rik21v-cctools-binutils-darwin/bin/strip -DCMAKE_RANLIB=/nix/store/69in1slwg74lqz3lzz15jbrck2rik21v-cctools-binutils-darwin/bin/ranlib -DCMAKE_AR=/nix/store/69in1slwg74lqz3lzz15jbrck2rik21v-cctools-binutils-darwin/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/lm2dbc71vc35qg1ks18jqr4r3yqs9bbg-xcbuild-0.1.2-pre -GNinja
dyld: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/lvgdjkmw5c108d7lxl2s7xh5c8nls9yb-libuv-1.30.1/lib/libuv.1.dylib
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/9a5rljhbayv85rn598qj95xgrl1flc7l-cmake-3.14.5/nix-support/setup-hook: line 15: 16703 Abort trap: 6           cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
builder for '/nix/store/6czsxshkicfpcpyfwhlwqf542cz159ca-xcbuild-0.1.2-pre.drv' failed with exit code 134
cannot build derivation '/nix/store/2mf4lyy8j2pby0hi9n69adv2vl0b77in-xcodebuild-0.1.2-pre.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5fmq3pfnkvy4zx7l74afkgmlqw7hfjrl-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zxs2hzrsraxa153c83ncbxq6a1k5iq50-developer_cmds-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kpk5x5l7ggdcvjzbk61h4x2py1dzp20j-top-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sxb8q6pkj5s8a67w26pzrsy1pwndklgs-Librpcsvc-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/siz5fhhld1pn82rw1y84bcs1p3ja1py9-top-1003.1-2008.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q2n1985lim6dccsfx0sryznb8nrp1lm4-procps-1003.1-2008.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yrykxc77s9ff6nh5vljvpl63m81axdlz-go-1.12.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zwjqak76hzyynwnvlahamamd360h3n8v-tendermint-0.32.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zwjqak76hzyynwnvlahamamd360h3n8v-tendermint-0.32.2.drv' failed
```

**To Reproduce**
Checkout #66306 and `nix-build -A tendermint` on Mac 

**Expected behavior**
Build succeeds and `./result/bin/tendermint` executable runs

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```shell
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(alexfmpe): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/alexfmpe/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66307
