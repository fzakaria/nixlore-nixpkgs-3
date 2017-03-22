From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Travis PR builds get killed in nix-instantiate of `eval-release.nix` while building nixpkgs-tarball-17.09pre1234.abcdef.drv
Date: Wed, 22 Mar 2017 08:27:00 +0000
Message-ID: <24200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24200
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No Travis PR build succeeded in the last 10 hours.

All of the failures I've seen to have one thing in common:
```
*** Downloading ‘https://cache.nixos.org/nar/079bb500c9337awi8jsl5m4bifxdzbf3h655k5pysrlxgjm990ij.nar.xz’ to ‘/nix/store/q3f9hj13hysgdb5yx5a50mnqmjgcjp5p-stdenv’...
building path(s) ‘/nix/store/pl254j9qpwmlyh2j0p8i0d1fgailh9w0-nixpkgs-tarball-17.09pre1234.abcdef’
unpacking sources
unpacking source archive /nix/store/gaw0bxd8kb2j3sqmdnq38b7gilff79cw-nixpkgs
source root is nixpkgs
patching sources
autoconfPhase
No bootstrap, bootstrap.sh, configure.in or configure.ac. Assuming this is not an GNU Autotools package.
configuring
release name is nixpkgs-17.09pre1234.abcdef
building
no Makefile, doing nothing
running tests
pkgs/os-specific/linux/musl/default.nix:  # nix-build "<nixpkgs/pkgs/stdenv/linux/make-bootstrap-tools.nix>"
pkgs/applications/virtualization/virtualbox/guest-additions/default.nix:  # Forced to 1.18 in <nixpkgs/nixos/modules/services/x11/xserver.nix>
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
checking Nixpkgs on i686-linux
checking Nixpkgs on x86_64-linux
checking Nixpkgs on x86_64-darwin
checking eval-release.nix
/nix/store/q3f9hj13hysgdb5yx5a50mnqmjgcjp5p-stdenv/setup: line 936:  1988 Killed                  nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix > /dev/null
build time elapsed:  0m0.036s 0m0.056s 4m22.732s 0m31.680s
builder for ‘/nix/store/kyyxxaa6b1mq6hsda2sbx0nrf8fj4s50-nixpkgs-tarball-17.09pre1234.abcdef.drv’ failed with exit code 137
error: build of ‘/nix/store/kyyxxaa6b1mq6hsda2sbx0nrf8fj4s50-nixpkgs-tarball-17.09pre1234.abcdef.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24200
