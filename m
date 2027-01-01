From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] libgepub: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:42 +0000
Message-ID: <610238.patch.712481d7fdb8@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/712481d7fdb89020fb46b8326e65441979a1abe6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgepub/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libgepub/package.nix b/pkgs/by-name/li/libgepub/package.nix
index ff3900346b65..101feaaa26a7 100644
--- a/pkgs/by-name/li/libgepub/package.nix
+++ b/pkgs/by-name/li/libgepub/package.nix
@@ -14,12 +14,12 @@
   libarchive,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libgepub";
   version = "0.7.3";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libgepub/${lib.versions.majorMinor version}/libgepub-${version}.tar.xz";
+    url = "mirror://gnome/sources/libgepub/${lib.versions.majorMinor finalAttrs.version}/libgepub-${finalAttrs.version}.tar.xz";
     sha256 = "WlZpWqipEy1nwHkqQPJSzgpI2dAytOGops6YrxT9Xhs=";
   };
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libgepub";
       versionPolicy = "none";
     };
   };
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     teams = [ lib.teams.gnome ];
   };
-}
+})
