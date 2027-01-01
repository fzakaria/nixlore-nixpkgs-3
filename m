From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] gnome-multi-writer: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:33 +0000
Message-ID: <610238.patch.eef5c2278c0d@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/eef5c2278c0de65fab154e777cbc9dca834759d1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-multi-writer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-multi-writer/package.nix b/pkgs/by-name/gn/gnome-multi-writer/package.nix
index b2b9afa3c869..4321cde543d2 100644
--- a/pkgs/by-name/gn/gnome-multi-writer/package.nix
+++ b/pkgs/by-name/gn/gnome-multi-writer/package.nix
@@ -19,12 +19,12 @@
   udisks,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-multi-writer";
   version = "3.35.90";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-multi-writer/${lib.versions.majorMinor version}/gnome-multi-writer-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-multi-writer/${lib.versions.majorMinor finalAttrs.version}/gnome-multi-writer-${finalAttrs.version}.tar.xz";
     sha256 = "07vgzjjdrxcp7h73z13h9agafxb4vmqx5i81bcfyw0ilw9kkdzmp";
   };
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gnome-multi-writer";
     };
   };
 
@@ -62,4 +62,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
   };
-}
+})
