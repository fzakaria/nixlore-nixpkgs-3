From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] qui: drop writableTmpDirAsHomeHook
Date: Thu, 24 Dec 2026 09:40:54 +0000
Message-ID: <606832.patch.898d39dbe6d6@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/898d39dbe6d6a0e926bb3523a2a8311e201c0d34
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094054.D823ZQVYhX0u0r8uGBGUdeX1gDqWJjiqi7aXFJMnG8M@z>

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
