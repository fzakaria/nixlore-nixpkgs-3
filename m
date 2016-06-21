From: "Severen Redwood" <severen@shrike.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adapta-gtk-theme: Add missing dependencies
Date: Tue, 21 Jun 2016 10:41:23 +0000
Message-ID: <16392.patch.67392e782911@nixpkgs.nixlore.dev>
In-Reply-To: <16392@nixpkgs.nixlore.dev>
References: <16392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16392/commits/67392e78291131ba802717ff0c08ea4200a3d803
X-GitHub-Login: severen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/adapta/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
index f31543b38a04..6f8b54b37bca 100644
--- a/pkgs/misc/themes/adapta/default.nix
+++ b/pkgs/misc/themes/adapta/default.nix
@@ -1,4 +1,16 @@
-{ stdenv, fetchgit, autoreconfHook, gtk-engine-murrine }:
+{
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkgconfig,
+  bundler,
+  sass,
+  glib,
+  libxml2,
+  inkscape,
+  gtk,
+  gtk-engine-murrine
+}:
 
 stdenv.mkDerivation rec {
   name = "adapta-gtk-theme-${version}";
@@ -19,8 +31,8 @@ stdenv.mkDerivation rec {
   };
 
   preferLocalBuild = true;
-  buildInputs = [ gtk-engine-murrine ];
-  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ gtk gtk-engine-murrine ];
+  nativeBuildInputs = [ autoreconfHook bundler sass glib libxml2 inkscape ];
 
   configureFlags = "--enable-chrome --disable-unity";
 }
