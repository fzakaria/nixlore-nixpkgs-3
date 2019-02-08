From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradio: clean-up
Date: Fri, 08 Feb 2019 15:59:45 +0000
Message-ID: <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
In-Reply-To: <55452@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452/commits/a16073e9832b060a1d56ea4a5d7499b383e91434
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gradio/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
index 3aea07235d8a..35c4aef3c733 100644
--- a/pkgs/applications/audio/gradio/default.nix
+++ b/pkgs/applications/audio/gradio/default.nix
@@ -4,7 +4,6 @@
 , desktop-file-utils
 , glib
 , gtk3
-, intltool
 , libsoup
 , json-glib
 , wrapGAppsHook
@@ -15,11 +14,10 @@
 , gst_all_1
 , gst_plugins ? with gst_all_1; [ gst-plugins-good gst-plugins-ugly ]
 }:
-let
-  version = "7.2";
 
-in stdenv.mkDerivation rec {
-  name = "gradio-${version}";
+stdenv.mkDerivation rec {
+  pname = "gradio";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "haecker-felix";
@@ -37,11 +35,11 @@ in stdenv.mkDerivation rec {
 
     python3
   ];
+
   buildInputs = [
     sqlite
 
     glib
-    intltool
     libsoup
     json-glib
 
@@ -51,11 +49,10 @@ in stdenv.mkDerivation rec {
 
     wrapGAppsHook
     desktop-file-utils
-    gsettings-desktop-schemas
   ] ++ gst_plugins;
 
-  enableParallelBuilding = true;
   postInstall = ''
+    # Running only needed commands from disabled in patchPhase meson_post_install.sh
     glib-compile-schemas "$out"/share/glib-2.0/schemas
   '';
 
