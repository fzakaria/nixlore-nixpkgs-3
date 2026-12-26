From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/57] sccache: 0.21.0 -> 0.23.0
Date: Sat, 26 Dec 2026 21:42:46 +0000
Message-ID: <607782.patch.339205ce0b5a@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/339205ce0b5a3ab829c45ca67025ccd71fbe13ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db4b9b526c13ecaed0d03c0f419c4632e96e9ac5)
---
 pkgs/by-name/sc/sccache/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 58dd38cb9150..18fcafac44be 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -15,17 +15,17 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "0.21.0";
+  version = "0.23.0";
   pname = "sccache";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "sccache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WkR7oVSVpr2RAiRULr0EEHZwb4zuZEvNVJthgxThmoI=";
+    hash = "sha256-T70qktUXoame/FWE8VpchY/+rOK6OrfbPZq0BSoh54o=";
   };
 
-  cargoHash = "sha256-sFEYobNmhdfTQt+uXHQQx4RnQmmc0nB2bJToqauV1es=";
+  cargoHash = "sha256-a8+9zqhgpiszwXqTUI0/I3DlxL6IN/ZhPuFPWWVM5lg=";
 
   __structuredAttrs = true;
 
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   }
   // lib.optionalAttrs distributed {
     # sccache-dist only builds on these platforms
-    # https://github.com/mozilla/sccache/blob/v0.21.0/src/bin/sccache-dist/main.rs#L38-L53
+    # https://github.com/mozilla/sccache/blob/v0.23.0/src/bin/sccache-dist/main.rs#L38-L53
     platforms =
       lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64)
       ++ lib.platforms.freebsd;
