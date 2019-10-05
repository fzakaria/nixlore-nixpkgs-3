From: "mtrsk" <marcos.schonfinkel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: add video and pdf preview options
Date: Sat, 05 Oct 2019 01:20:26 +0000
Message-ID: <70432.patch.a8014460a67d@nixpkgs.nixlore.dev>
In-Reply-To: <70432@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432/commits/a8014460a67d223258e037d53226d79ccc4e21db
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ranger/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 7045228d6a2f..f83ff1d8d70f 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -1,9 +1,13 @@
 { stdenv, lib, fetchFromGitHub, python3Packages, file, less, highlight
-, imagePreviewSupport ? true, w3m ? null}:
+, imagePreviewSupport ? true, w3m ? null
+, pdfPreviewSupport ? true, poppler_utils ? null
+, videoPreviewSupport ? true, ffmpegthumbnailer ? null}:
 
 with stdenv.lib;
 
 assert imagePreviewSupport -> w3m != null;
+assert pdfPreviewSupport -> poppler_utils != null;
+assert videoPreviewSupport -> ffmpegthumbnailer != null;
 
 python3Packages.buildPythonApplication rec {
   name = "ranger-${version}";
@@ -20,7 +24,9 @@ python3Packages.buildPythonApplication rec {
 
   checkInputs = with python3Packages; [ pytest ];
   propagatedBuildInputs = [ file ]
-    ++ lib.optional (imagePreviewSupport) [ python3Packages.pillow ];
+    ++ lib.optional (imagePreviewSupport) [ python3Packages.pillow ]
+    ++ lib.optional (pdfPreviewSupport) [ poppler_utils ]
+    ++ lib.optional (videoPreviewSupport) [ ffmpegthumbnailer ];
 
   checkPhase = ''
     py.test tests
@@ -52,6 +58,12 @@ python3Packages.buildPythonApplication rec {
     # give image previews out of the box when building with w3m
     substituteInPlace ranger/config/rc.conf \
       --replace "set preview_images false" "set preview_images true"
+  '' + optionalString pdfPreviewSupport ''
+    # edits scope.sh and enables video previews via ffmpegthumbnailer
+    sed -i -e '/#\s*application\/pdf/,/&& exit\s6/s/#//' ranger/data/scope.sh
+  '' + optionalString videoPreviewSupport ''
+    # edits scope.sh and enables pdf previews via pdftoppm
+    sed -i -e '/#\s*video/,/exit 1/s/#//' ranger/data/scope.sh
   '';
 
   meta =  with lib; {
