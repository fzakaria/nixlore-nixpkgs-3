From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Thu, 10 Jan 2019 15:21:21 +0000
Message-ID: <53760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR bumps gcc used in `stdenv` to version 8. The main motivation for this is the ability to add `-fstack-clash-protection` to our default hardening flags (#53753). This will be done in a separate PR.

I anticipate quite a few of broken packages because there are some new checks, i.e. for array bounds and format truncation.

There is also an old `gcc8` branch which I noticed just now thanks to @Synthetica9. I'll cherry-pick changes from there.

Hydra Job: https://hydra.nixos.org/jobset/nixpkgs/gcc8
Newly failing builds with gcc8: https://hydra.nixos.org/eval/1500732?compare=staging-next

**Current state:** Most packages seem to build. `clang` segfaults currently. `gcc` fails on Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53760
base-commit: 9cfae76fc5f0a3a51e91d617887d8fe34317885d
