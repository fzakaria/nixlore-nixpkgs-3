From: "Ioannis Koutras" <ioannis.koutras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! libfilezilla: 0.13.0 -> 0.15.1
Date: Tue, 05 Mar 2019 13:59:54 +0000
Message-ID: <56883.patch.614c2936fdde@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883/commits/614c2936fddec84d0dc15c4ad139a6756963d334
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfilezilla/default.nix            | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
index cf83f539bfa2..ee44ffc74405 100644
--- a/pkgs/development/libraries/libfilezilla/default.nix
+++ b/pkgs/development/libraries/libfilezilla/default.nix
@@ -1,19 +1,16 @@
-{ stdenv, fetchsvn, autoconf, automake, libtool, nettle, pkgconfig }:
+{ stdenv, fetchurl, pkgconfig, nettle }:
 
 stdenv.mkDerivation rec {
   name = "libfilezilla-${version}";
   version = "0.15.1";
 
-  src = fetchsvn {
-    url = "https://svn.filezilla-project.org/svn/libfilezilla/tags/${version}";
-    sha256 = "0nhi75rr0hzql7533i78bkvnrjgh0dv5g5vfwfidjkli2xk9i867";
+  src = fetchurl {
+    url = "https://download.filezilla-project.org/libfilezilla/${name}.tar.bz2";
+    sha256 = "17zlhw5b1a7jzh50cbpy2is3sps5lnzch5yf9qm7mwrviw9c8j10";
   };
 
-  buildInputs = [ autoconf automake libtool nettle pkgconfig ];
-
-  preConfigure = ''
-    autoreconf -i
-    '';
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ nettle ];
 
   meta = with stdenv.lib; {
     homepage = https://lib.filezilla-project.org/;
