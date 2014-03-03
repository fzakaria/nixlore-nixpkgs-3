From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: don't assume /bin/sh is bash
Date: Mon, 03 Mar 2014 14:22:06 +0000
Message-ID: <1870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1870
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression for glibc incorrectly assumes that `/bin/sh` is bash. That's fine on NixOS, but when running Nix on other distributions, the scripts shipped with glibc may be broken. This is particularly bad on Debian-based systems, where `/bin/sh` is dash!

The solution I propose is to use `/usr/bin/env bash` instead. This works on NixOS, and the location of `env` is standardized by the LSB specification, so it should work on ~all distributions. This fixes several builds that were failing on Ubuntu because `ldd` was broken.

Thanks to @ktosiek for pointing out that `ldd` is a script and that `/bin/sh` is not bash on Ubuntu!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1870
base-commit: 6c12e8d2bde6bd5d775230359ed5312908b4abbc
