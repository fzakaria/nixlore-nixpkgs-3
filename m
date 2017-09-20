From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] top-level: Remove useless abstractions
Date: Wed, 20 Sep 2017 05:24:19 +0000
Message-ID: <29584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29584
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. `forcedNativePackages` is not needed if splicing and `buildPackages` is used correctly.

2. `wrapCCCross` is not needed now that `gcc-cross-wrapper` has been removed in lieu of a generalized `cc-wrapper`.

The vim change is good practice, and needed to get the perfect hash diff :).

###### Things done

All tested native and cross hashes are preserved. (!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29584
base-commit: c1de354a3db238ddd1c125a77fd931566b2dda47
