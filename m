From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Eliminate incorrect version checks from cabalJs
Date: Fri, 02 Jan 2015 19:28:29 +0000
Message-ID: <5533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5533
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, cabalJs checks ghc.version to enable various features.  However, ghcjs's version scheme does not correspond to ghc's, so these checks fail.  Furthermore, there is no version of ghcjs that lacks support for any of these features.

This patch removes all version-based capability checking from pkgs/build-support/cabal/ghcjs.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5533
base-commit: ab18f1509ac150e2fa649f7e198923d46c89a23b
