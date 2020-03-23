From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: An Emacs package cannot have more than 17 dependencies
Date: Mon, 23 Mar 2020 17:16:17 +0000
Message-ID: <83230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83230
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It appears that when a Emacs package starts to have more than 17 dependent packages something related to implicit hooks goes wrong. Consider the following:
```nix
let
  pkgs = import <nixpkgs> {};
  mkConfig = epkgs: epkgs.trivialBuild {
    pname = "my-test";
    src = pkgs.lib.sourceByRegex ./. [
      "^.*\.el$"
    ];
    unpackCmd = ''
      echo "This is it: $curSrc"
      echo "Basename: $(basename -- "$curSrc")"
      echo "$(stripHash "$curSrc")"
      _defaultUnpack "$curSrc"
    '';
    packageRequires = with epkgs; [
      ace-link
      ace-popup-menu
      ace-window
      aggressive-indent
      auctex
      avy
      avy-menu
      char-menu
      counsel
      cyphejor
      direnv
      f
      yaml-mode
      zenburn-theme
      ztree
      zygospore
      zzz-to-char
    ];
  };
in mkConfig pkgs.emacs26Packages
```
In this form `nix-build` fails:
```
$ nix-build
these derivations will be built:
  /nix/store/4sviv2ilrkj4ww1c7qjdng2rk4xhirj2-emacs-my-test.drv
building '/nix/store/4sviv2ilrkj4ww1c7qjdng2rk4xhirj2-emacs-my-test.drv'...
unpacking sources
unpacking source archive /nix/store/zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
Current source: /nix/store/zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 82: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/basename: Argument list too long
Basename on curSrc:
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 805: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/basename: Argument list too long
Strip hash:
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 805: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/basename: Argument list too long
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 826: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/cp: Argument list too long
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 805: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/basename: Argument list too long
/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup: line 826: /nix/store/3qgg8xzdyfd7nql0qlkb1xpnrfz4k1s2-coreutils-8.31/bin/cp: Argument list too long
do not know how to unpack source archive /nix/store/zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
builder for '/nix/store/4sviv2ilrkj4ww1c7qjdng2rk4xhirj2-emacs-my-test.drv' failed with exit code 1
error: build of '/nix/store/4sviv2ilrkj4ww1c7qjdng2rk4xhirj2-emacs-my-test.drv' failed
```
Looking at the `/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux/setup` file, I found that it first sees that `src` points to a directory. So it tries to strip the hash from the directory name and copy it. `basename` invocation inside of `stripHash` fails. When I added an explicit invocation of `basename`, it reported line 82, this is inside of `_callImplicitHook` function definition. I have no idea what is going on here.

Interestingly, if I delete just one dependent package from the list, `nix-build` starts to pass:
```
$ nix-build
these derivations will be built:
  /nix/store/b3r3hbjrqczzmgrgdn5adfip5xqfzjp0-emacs-my-test.drv
building '/nix/store/b3r3hbjrqczzmgrgdn5adfip5xqfzjp0-emacs-my-test.drv'...
unpacking sources
unpacking source archive /nix/store/zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
Current source: /nix/store/zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
Basename on curSrc: zsz6k61jzdq8ykzsrknz04jnjm5wa3w5-emacs
Strip hash: emacs
source root is emacs
patching sources
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n2bl2cckismbwfjvgff8fbkws6xky0sv-emacs-my-test
strip is /nix/store/7wy2mifb0igrp9hzf9dzwddadbs7ai7d-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/n2bl2cckismbwfjvgff8fbkws6xky0sv-emacs-my-test
checking for references to /build/ in /nix/store/n2bl2cckismbwfjvgff8fbkws6xky0sv-emacs-my-test...
/nix/store/n2bl2cckismbwfjvgff8fbkws6xky0sv-emacs-my-test
```
It would be nice if we could fix this bug. I understand that this many dependencies is unusual for Emacs packages, but I'm experimenting with defining my configuration as a package which depends on packages that I use, so finally I can use `emacsWithPackages` and get Emacs with my configuration included and pre-built.

**To Reproduce**

You can use the snippet from above. I used `b2935fbeceaea0b64df4401545d7c8ea29102120` of nixpkgs.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.03.git.b2935fbecea (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre7250_94c93437`
 - channels(mark): `"nixos-18.09.2337.5d972dd2c94"`
 - channels(root): `"nixos-19.03.173651.ca6b6595392"`
 - nixpkgs: `/home/mark/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83230
