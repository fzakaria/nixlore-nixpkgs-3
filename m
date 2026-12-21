From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] qui: drop writableTmpDirAsHomeHook
Date: Mon, 21 Dec 2026 23:17:38 +0000
Message-ID: <605759.patch.88b0cd4084e3@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/88b0cd4084e37b81a59e6f9ba3b2e5536d20f148
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231738.POvVJWgdlha4vDwk5VQSnwRom029eFYMIv7cQ3u-BL0@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
