From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv-native broken on master and 18.03
Date: Thu, 12 Apr 2018 07:37:16 +0000
Message-ID: <38825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38825
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The stdenv-native component is broken on master and version 18.03. stdenv-native is used when deploying packages with Nix on unconventional operating systems such as, Cygwin or FreeBSD.

When attempting to build a package, I see the following error message:

````
error: anonymous function at /home/sander/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1 called without required argument 'bintools', at /home/sander/nixpkgs/pkgs/stdenv/native/default.nix:122:10
(use '--show-trace' to show detailed location information)
````

It appears that the mandatory `bintools` parameter in the `pkgs/stdenv/native/default.nix` is not propagated.

On 17.09, stdenv-native still seems to work.

### Steps to reproduce

Building a trivial package, such as GNU Hello:

````bash
$ nix-build -A hello
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38825
