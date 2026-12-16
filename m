From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apery: correct updateScript to bump cargoHash
Date: Wed, 16 Dec 2026 19:27:22 +0000
Message-ID: <603374.patch.0402650dbb64@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/0402650dbb6419c6c54c5e087b480de24e483bc0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater does not bump cargoHash

Co-authored-by: Adam Dinwoodie <adam@dinwoodie.org>
---
 pkgs/by-name/ap/apery/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 50df1030fa71..1b5079f01150 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchzip,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -61,9 +61,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-    branch = "master";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      # Ignore non-version tags, such as "WCSC30"
+      "--version-regex=^v([0-9].+)"
+    ];
   };
 
   meta = {
