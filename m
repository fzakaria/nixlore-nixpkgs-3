From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pdfpc: update to current unstable version
Date: Sun, 25 Sep 2016 17:34:35 +0000
Message-ID: <18957.patch.d6e579c2f4bf@nixpkgs.nixlore.dev>
In-Reply-To: <18957@nixpkgs.nixlore.dev>
References: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957/commits/d6e579c2f4bf2498eb4df4da2253b1238a0ba5a6
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unstable version is required to use a newer vala version.
The problem was fixed Apr 19, but no new pdfpc release was made since
then.
Upstream bug report: https://github.com/pdfpc/pdfpc/issues/168
---
 pkgs/applications/misc/pdfpc/default.nix | 13 +++++++------
 pkgs/top-level/all-packages.nix          |  1 -
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 96ad943ad57c..6b7190f30d5d 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -1,21 +1,22 @@
-{ stdenv, fetchFromGitHub, cmake, makeWrapper, pkgconfig, vala_0_26, gtk3, libgee
+{ stdenv, fetchFromGitHub, cmake, makeWrapper, pkgconfig, gnome3
 , poppler, libpthreadstubs, gstreamer, gst-plugins-base, librsvg }:
 
 stdenv.mkDerivation rec {
   name = "${product}-${version}";
   product = "pdfpc";
-  version = "4.0.2";
+  version = "4.0.2-unstable-2016-09-24";
 
   src = fetchFromGitHub {
     repo = "pdfpc";
     owner = "pdfpc";
-    rev = "v${version}";
-    sha256 = "0151i9msagcqcfaddgd1vkmman0qgqy6s3714sqas568r4r9ngdk";
+    rev = "b7816ea373d52e178e0784770ce985975a4f7a35";
+    sha256 = "17nnqcz4jh8p3r0nidmdc9qz1c9l8jqs07cs16hg2j2g1p343kgx";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
-  buildInputs = [ gstreamer gst-plugins-base vala_0_26 gtk3 libgee poppler
-                  libpthreadstubs makeWrapper librsvg ];
+  buildInputs = [ gstreamer gst-plugins-base poppler
+                  libpthreadstubs makeWrapper librsvg ]
+                ++ (with gnome3; [ vala gtk3 libgee]);
 
   postInstall = ''
     wrapProgram $out/bin/pdfpc \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 404965ccf52b..efdc72453840 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14572,7 +14572,6 @@ in
   pdfgrep  = callPackage ../tools/typesetting/pdfgrep { };
 
   pdfpc = callPackage ../applications/misc/pdfpc {
-    inherit (gnome3) libgee;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
