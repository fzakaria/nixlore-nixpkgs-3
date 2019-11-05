From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kicad: set PYTHONPATH for kicad and pcbnew
Date: Tue, 05 Nov 2019 03:20:02 +0000
Message-ID: <72813.patch.500a1bf87150@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813/commits/500a1bf8715073263535101442d6109ca758aea7
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/electronics/kicad/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 35439cc726e2..0e2aa99022fc 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
     lndir
   ];
 
-  pythonPath = [ wxPython ];
+  pythonPath = [ wxPython pythonPackages.six ];
   propagatedBuildInputs = [
     wxPython
     pythonPackages.six
@@ -59,7 +59,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     libGLU_combined zlib libX11 pcre libXdmcp glew glm libpthreadstubs
-    cairo curl openssl boost wxGTK swig wxPython
+    cairo curl openssl boost wxGTK swig
   ] ++ optional (oceSupport) opencascade
     ++ optional (ngspiceSupport) libngspice;
 
@@ -98,13 +98,15 @@ in stdenv.mkDerivation rec {
 # since wrapGApp needs most of these set explicitly anyway (with dontWrapGApps = true;), lets not depend on it
   preFixup = ''
     buildPythonPath "$out $pythonPath"
-    gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")
     wrapProgram "$out/bin/kicad" \
       --prefix LD_LIBRARY_PATH : "${libngspice}/lib" \
       --prefix XDG_DATA_DIRS : "${wxGTK.gtk}/share/gsettings-schemas/${wxGTK.gtk.name}" \
       --prefix XDG_DATA_DIRS : ""${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \
       --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
-      --prefix XDG_DATA_DIRS : "$out/share"
+      --prefix XDG_DATA_DIRS : "$out/share" \
+      --set PYTHONPATH "$program_PYTHONPATH"
+    wrapProgram "$out/bin/pcbnew" \
+      --set PYTHONPATH "$program_PYTHONPATH"
   '';
 
   meta = {
