From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] qui: drop writableTmpDirAsHomeHook
Date: Tue, 22 Dec 2026 17:26:21 +0000
Message-ID: <606041.patch.898d39dbe6d6@nixpkgs.nixlore.dev>
In-Reply-To: <606041@nixpkgs.nixlore.dev>
References: <606041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606041/commits/898d39dbe6d6a0e926bb3523a2a8311e201c0d34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 88b0cd4084e37b81a59e6f9ba3b2e5536d20f148)
---
 pkgs/by-name/qu/qui/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index a7c5ca11cde9..2ccafab6211f 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -10,7 +10,6 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
-  writableTmpDirAsHomeHook,
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
@@ -73,10 +72,6 @@ buildGo127Module (finalAttrs: {
     "-X main.PolarOrgID="
   ];
 
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
   checkFlags =
     let
       # The capture tests find go-qbittorrent's fixtures with `go list -m`,
