From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] jsonrpc-glib: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:38 +0000
Message-ID: <610238.patch.5f567367f162@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/5f567367f162a11ceee0319d8c83047474919f79
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonrpc-glib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/js/jsonrpc-glib/package.nix b/pkgs/by-name/js/jsonrpc-glib/package.nix
index ab7c50733764..7238ec93abed 100644
--- a/pkgs/by-name/js/jsonrpc-glib/package.nix
+++ b/pkgs/by-name/js/jsonrpc-glib/package.nix
@@ -13,7 +13,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jsonrpc-glib";
   version = "3.44.2";
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/jsonrpc-glib/${lib.versions.majorMinor version}/jsonrpc-glib-${version}.tar.xz";
+    url = "mirror://gnome/sources/jsonrpc-glib/${lib.versions.majorMinor finalAttrs.version}/jsonrpc-glib-${finalAttrs.version}.tar.xz";
     sha256 = "llSWtuExTzRotIKl2ANA3DsDQKVALXeDytJBVK7nc5Y=";
   };
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "jsonrpc-glib";
       versionPolicy = "odd-unstable";
     };
   };
@@ -69,4 +69,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
   };
-}
+})
