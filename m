From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs tarball is broken
Date: Mon, 18 Jun 2018 19:58:56 +0000
Message-ID: <42179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42179
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball build

    $ nix-build --no-out-link pkgs/top-level/release.nix -A tarball

is broken since 1eacf21bd4cf88fe284bb1687e35a52389e6caac. Ping @Ericson2314. The error message is:

~~~
error: while evaluating 'lowPrio' at /build/nixpkgs/lib/meta.nix:52:13, called from /build/nixpkgs/pkgs/development/compilers/llvm/5/default.nix:39:22:
while evaluating 'addMetaAttrs' at /build/nixpkgs/lib/meta.nix:15:28, called from /build/nixpkgs/lib/meta.nix:52:18:
while evaluating the attribute 'clang-unwrapped.man' at /build/nixpkgs/pkgs/stdenv/darwin/default.nix:327:35:
attribute 'man' missing, at /build/nixpkgs/pkgs/development/compilers/llvm/5/default.nix:39:30
build time elapsed:  0m0.082s 0m0.076s 1m56.668s 0m5.366s
builder for '/nix/store/l5395m7fh7ij8pqn94bykmnqqzyhy2gk-nixpkgs-tarball-18.09pre1234.abcdef.drv' failed with exit code 1
~~~

This issue blocks updates of the `nixos-unstable` channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42179
