From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gimpPlugins.resynthesizer: rename from resynthesizer2
Date: Sun, 12 May 2019 12:43:55 +0000
Message-ID: <61365.patch.2d68295beac2@nixpkgs.nixlore.dev>
In-Reply-To: <61365@nixpkgs.nixlore.dev>
References: <61365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61365/commits/2d68295beac21fd974948a7ce1c1f6bd20f39ff7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/plugins/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index ac68e3776961..f090ad30ae4f 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -3,7 +3,7 @@
 # preferences -> Folders -> Plug-ins
 # same applies for the scripts
 
-{ pkgs, gimp }:
+{ config, pkgs, gimp }:
 let
   inherit (pkgs) stdenv fetchurl pkgconfig intltool glib fetchFromGitHub;
   inherit (gimp) targetPluginDir targetScriptDir;
@@ -91,7 +91,7 @@ stdenv.lib.makeScope pkgs.newScope (self: with self; {
     meta.broken = true;
   };
 
-  resynthesizer2 = pluginDerivation rec {
+  resynthesizer = pluginDerivation rec {
     /* menu:
       Filters/Map/Resynthesize
       Filters/Enhance/Smart enlarge
@@ -224,4 +224,8 @@ stdenv.lib.makeScope pkgs.newScope (self: with self; {
   };
   */
 
+} // stdenv.lib.optionalAttrs (config.allowAliases or true) {
+
+  resynthesizer2 = resynthesizer;
+
 })
