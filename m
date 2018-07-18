From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lollypop: wrap search provider
Date: Wed, 18 Jul 2018 15:41:50 +0000
Message-ID: <43742.patch.6c7dd163845f@nixpkgs.nixlore.dev>
In-Reply-To: <43742@nixpkgs.nixlore.dev>
References: <43742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43742/commits/6c7dd163845fecf103d6ae2af0ff665454c95c04
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lollypop/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
index 1c58f4f79cd9..49da1c80d8ff 100644
--- a/pkgs/applications/audio/lollypop/default.nix
+++ b/pkgs/applications/audio/lollypop/default.nix
@@ -13,15 +13,15 @@ stdenv.mkDerivation rec  {
     sha256 = "1iwv0fj50h0xynv152anisbq29jfbmb9hpm60kaa9a9hdiypskcc";
   };
 
-  nativeBuildInputs = with python36Packages; [
+  nativeBuildInputs = [
     appstream-glib
     desktop-file-utils
     gobjectIntrospection
     meson
     ninja
     pkgconfig
+    python36Packages.wrapPython
     wrapGAppsHook
-    wrapPython
   ];
 
   buildInputs = [ glib ] ++ (with gnome3; [
@@ -41,7 +41,11 @@ stdenv.mkDerivation rec  {
     pylast
   ];
 
-  postFixup = "wrapPythonPrograms";
+  preFixup = ''
+    buildPythonPath "$out/libexec/lollypop-sp $pythonPath"
+
+    gappsWrapperArgs+=( --prefix PYTHONPATH : "$program_PYTHONPATH" )
+  '';
 
   postPatch = ''
     chmod +x ./meson_post_install.py
