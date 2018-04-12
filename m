From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/83] poedit: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:46 +0000
Message-ID: <38858.patch.aa6ee2ad0e63@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/aa6ee2ad0e63fcfdff7690c17b5e9a1cd7275c40
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/poedit/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/poedit/default.nix b/pkgs/tools/text/poedit/default.nix
index 5ed59ff12c36..624362f90474 100644
--- a/pkgs/tools/text/poedit/default.nix
+++ b/pkgs/tools/text/poedit/default.nix
@@ -1,14 +1,15 @@
-{ stdenv, fetchurl, wxGTK29, boost }:
+{ stdenv, fetchurl, wxGTK_3, boost }:
 
 stdenv.mkDerivation rec {
-  name = "poedit-1.5.7";
+  name = "poedit-${version}";
+  version = "1.5.7";
 
   src = fetchurl {
     url = "http://prdownloads.sourceforge.net/poedit/${name}.tar.gz";
     sha256 = "0y0gbkb1jvp61qhh8sh7ar8849mwirizc42pk57zpxy84an5qlr4";
   };
 
-  buildInputs = [ wxGTK29 boost ];
+  buildInputs = [ wxGTK_3 boost ];
 
   meta = with stdenv.lib; {
     description = "Cross-platform gettext catalogs (.po files) editor";
