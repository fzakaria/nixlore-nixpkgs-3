From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kicad: add python six package as dep
Date: Tue, 05 Nov 2019 03:20:01 +0000
Message-ID: <72813.patch.981564d7a943@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813/commits/981564d7a943900967710b72e6ff92fe752d37b9
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for python scripting support.
---
 pkgs/applications/science/electronics/kicad/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index ed69d7aa3cc1..35439cc726e2 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -52,7 +52,10 @@ in stdenv.mkDerivation rec {
   ];
 
   pythonPath = [ wxPython ];
-  propagatedBuildInputs = [ wxPython ];
+  propagatedBuildInputs = [
+    wxPython
+    pythonPackages.six
+  ];
 
   buildInputs = [
     libGLU_combined zlib libX11 pcre libXdmcp glew glm libpthreadstubs
@@ -96,7 +99,6 @@ in stdenv.mkDerivation rec {
   preFixup = ''
     buildPythonPath "$out $pythonPath"
     gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")
-
     wrapProgram "$out/bin/kicad" \
       --prefix LD_LIBRARY_PATH : "${libngspice}/lib" \
       --prefix XDG_DATA_DIRS : "${wxGTK.gtk}/share/gsettings-schemas/${wxGTK.gtk.name}" \
