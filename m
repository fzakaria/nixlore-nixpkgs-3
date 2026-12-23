From: =?utf-8?q?Cl=C3=A9mentine?= <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyspotify: 0.6.1 -> 0.7.0
Date: Wed, 23 Dec 2026 16:18:29 +0000
Message-ID: <606537.patch.d67cc45b696b@nixpkgs.nixlore.dev>
In-Reply-To: <606537@nixpkgs.nixlore.dev>
References: <606537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606537/commits/d67cc45b696bb48fd2506dd5e1373ee4b9e7d354
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyspotify/go-librespot.nix |  6 +++---
 pkgs/by-name/la/lazyspotify/package.nix      | 15 ++++++++++-----
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/la/lazyspotify/go-librespot.nix b/pkgs/by-name/la/lazyspotify/go-librespot.nix
index 7eff1d155b35..45e941f38576 100644
--- a/pkgs/by-name/la/lazyspotify/go-librespot.nix
+++ b/pkgs/by-name/la/lazyspotify/go-librespot.nix
@@ -12,7 +12,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazyspotify-librespot";
-  version = "0.8.0";
+  version = "0.10.8.1";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ buildGoModule (finalAttrs: {
     owner = "dubeyKartikay";
     repo = "go-librespot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HAuBSgf+15IZJENStS30Pc3BhOWkzBstA5sUNfjIO98=";
+    hash = "sha256-+XqZ3l8X+JZkaWDn3SKBthX2sNmv3rKyK1dxJP796Gs=";
   };
 
-  vendorHash = "sha256-WLyKs35MxCxs96hG6FTYsLhDKYDmhg6125i22kW+K7M=";
+  vendorHash = "sha256-kpmixh5yl0cMgdoMV09XkXSN3w265r+Q+VuzqTZ+NsY=";
 
   subPackages = [ "cmd/daemon" ];
 
diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index 60f59f6351ce..6edb72b0b5da 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -5,9 +5,12 @@
   lib,
   versionCheckHook,
 }:
+let
+  go-librespot = callPackage ./go-librespot.nix { };
+in
 buildGoModule (finalAttrs: {
   pname = "lazyspotify";
-  version = "0.6.1";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -15,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "dubeyKartikay";
     repo = "lazyspotify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLmaWIRYBJ5ErugKbg7ndW7Pf5Dozh6K1J2lSP8rTvE=";
+    hash = "sha256-4sREW7WXcnX8zH5bcqkEypAnfzlgvTsOyKH3ZbKw7Z0=";
   };
 
   vendorHash = "sha256-Axdt3/3ZOZY9Z5VUI6Wh77oIREOO26ODMyEgtscTmn8=";
@@ -26,14 +29,16 @@ buildGoModule (finalAttrs: {
     "-s"
     "-w"
     "-X github.com/dubeyKartikay/lazyspotify/buildinfo.Version=${finalAttrs.version}"
-    "-X github.com/dubeyKartikay/lazyspotify/buildinfo.PackagedDaemonPath=${
-      lib.getExe (callPackage ./go-librespot.nix { })
-    }"
+    "-X github.com/dubeyKartikay/lazyspotify/buildinfo.PackagedDaemonPath=${lib.getExe go-librespot}"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru = {
+    librespot = go-librespot;
+  };
+
   meta = {
     description = "Terminal Spotify client for macOS and Linux";
     homepage = "https://dubeykartikay.github.io/lazyspotify/";
