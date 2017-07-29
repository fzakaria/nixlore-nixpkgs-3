From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Channels i686: build nixos-unstable-small with tests but not nixpkgs-unstable-(small)
Date: Sat, 29 Jul 2017 07:21:40 +0000
Message-ID: <27731.patch.8c4728e8a7bd@nixpkgs.nixlore.dev>
In-Reply-To: <27731@nixpkgs.nixlore.dev>
References: <27731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27731/commits/8c4728e8a7bd3ce8aa08456e220bc281f2d14e8e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR modifies three channels:

- nixos-unstable-small will provide binaries for i686. Failing tests
will also be blockers.
- nixpkgs-unstable(-small) no longer provides binaries for i686.

These changes will also have effect on 17.09 stable.
---
 nixos/release-combined.nix | 2 +-
 nixos/release-small.nix    | 2 +-
 pkgs/top-level/release.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ecbd317cb9a4..054f1c3d0a07 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -4,7 +4,7 @@
 
 { nixpkgs ? { outPath = ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
-, supportedSystems ? [ "x86_64-linux" "i686-linux" ]
+, supportedSystems ? [ "x86_64-linux" ]
 }:
 
 let
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 28f1340caf8d..79a75178ccd8 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -4,7 +4,7 @@
 
 { nixpkgs ? { outPath = ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
-, supportedSystems ? [ "x86_64-linux" ] # no i686-linux
+, supportedSystems ? [ "x86_64-linux" "i686-linux" ]
 }:
 
 let
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index be57b40fca64..f5b62ce30de2 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -12,7 +12,7 @@
 { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
 , officialRelease ? false
 , # The platforms for which we build Nixpkgs.
-  supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ]
+  supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
 , # Strip most of attributes when evaluating to spare memory usage
   scrubJobs ? true
 , # Attributes passed to nixpkgs. Don't build packages marked as unfree.
