From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Define {build,host,target}Platform in stdenv
Date: Thu, 06 Jul 2017 15:51:25 +0000
Message-ID: <27179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27179
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/issues/27069 In particular, make derivation needs to be aware of the target platforms sometimes, and right now it can't be. An alternative would be to make stdenv unaware, but tack on `mkDerivation` separately so it alone is aware.

This depends on https://github.com/NixOS/nixpkgs/pull/27045 to be merged first.

###### Things done

No native hashes are changed. Some cross hashes are changed, but only changed because `stdenv.is*` properly evaluates to the host platform when cross compiling too.

[I had PR that was supposed to fix that `stdenv.is*` behavior before, but it only did so natively when `hostPlatform == buildPlatform`. This partial fix was necessary because `meta.platform` and it were coupled, and `meta.platform` still needs to be checked against the build platform until I can audit the packages we cross compile today. Down the road I'll fix those packages, but also teach meta checking that there's 3 platforms, not 1.]

Built the manual locally (along with the other Travis-built derivations for Linux).

---

CC @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27179
base-commit: ff5423cdca4adc5a18463be1aa1dd1603453c724
