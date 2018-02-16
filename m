From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slic3r-prusa3d: use system version for eigen and glew
Date: Fri, 16 Feb 2018 21:37:10 +0000
Message-ID: <35058.patch.8d58c1e516a2@nixpkgs.nixlore.dev>
In-Reply-To: <35058@nixpkgs.nixlore.dev>
References: <35058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35058/commits/8d58c1e516a2c89da3e69d9a6d427215e4769d58
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't provide eigen and glew, vendored versions are used.
---
 pkgs/applications/misc/slic3r-prusa3d/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/slic3r-prusa3d/default.nix b/pkgs/applications/misc/slic3r-prusa3d/default.nix
index 0fbafbfce43a..a4ac924cfae0 100644
--- a/pkgs/applications/misc/slic3r-prusa3d/default.nix
+++ b/pkgs/applications/misc/slic3r-prusa3d/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchFromGitHub, makeWrapper, which, cmake, perl, perlPackages,
-  boost, tbb, wxGTK30, pkgconfig, gtk3, fetchurl, gtk2, bash, mesa_glu }:
+  boost, tbb, wxGTK30, pkgconfig, gtk3, fetchurl, gtk2, bash, mesa_glu,
+  glew, eigen }:
 let
   AlienWxWidgets = perlPackages.buildPerlPackage rec {
     name = "Alien-wxWidgets-0.69";
@@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
     cmake
     perl
     makeWrapper
+    eigen
+    glew
     tbb
     which
     Wx
