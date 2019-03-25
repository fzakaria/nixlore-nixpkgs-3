From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: use fetchurlBoot for zlib deps
Date: Mon, 25 Mar 2019 19:13:03 +0000
Message-ID: <58283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58283
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since #56067 went in, I've been getting infinite recursion errors. I eventually tracked the problem down to zlib using fetchurl.  This patch ensures that fetchurl zlib dependencies correctly use fetchurlBoot instead.

```
error: while evaluating the attribute 'buildCommand' of the derivation 'modules' at /mnt/home/dylan/nix/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'patches' of the derivation 'perl-5.28.1' at /mnt/home/dylan/nix/nixpkgs/pkgs/development/interpreters/perl/default.nix:28:5:
while evaluating the attribute 'nativeBuildInputs' of the derivation '0001-Fix-missing-build-dependency-for-pods.patch' at /mnt/home/dylan/nix/nixpkgs/pkgs/build-support/fetchurl/default.nix:115:3:
while evaluating the attribute 'configureFlags' of the derivation 'curl-7.64.0' at /mnt/home/dylan/nix/nixpkgs/pkgs/tools/networking/curl/default.nix:27:3:
while evaluating the attribute 'buildInputs' of the derivation 'libssh2-1.8.1' at /mnt/home/dylan/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:183:11:
while evaluating the attribute 'src' of the derivation 'zlib-1.2.11' at /mnt/home/dylan/nix/nixpkgs/pkgs/development/libraries/zlib/default.nix:8:3:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'zlib-1.2.11.tar.gz' at /mnt/home/dylan/nix/nixpkgs/pkgs/build-support/fetchurl/default.nix:115:3:
infinite recursion encountered, at undefined position
```

This exact problem I'm seeing may be specific to a custom overlay using genericStdenv, but I'm honestly not sure why this isn't a problem for general builds too.

(Also includes a related fix to the curl postInstall to not reference a null libssh2.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58283
base-commit: 9e693a074d0c725f575742d7b2b7318cc7ec6dee
