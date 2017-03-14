From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file
Date: Tue, 14 Mar 2017 02:31:00 +0000
Message-ID: <23880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23880
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be quite annoying that callCabal2nix will build a new derivation if anything in the source has changed, even if the cabal file hasn't. In particular, you can trick Stack and Intero to work with a Nix based setup by using Stack's Nix integration and throwing away the `ghc` it gives you, but Intero freaks out when it sees `building path(s) ...` unexpectedly.

This patch uses `cabal2nix` on a filtered source that only includes the cabal file, then restores the `src` in the resulting derivation. This way the `cabal2nix-<name>` derivations will be cached between builds where non-cabal-files were changed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23880
base-commit: 25e75cd5805fe427b1588ed87b108a29cfb81e80
