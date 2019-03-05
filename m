From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libfilezilla: 0.13.0 -> 0.15.1
Date: Tue, 05 Mar 2019 13:59:52 +0000
Message-ID: <56883.patch.017640a0759e@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883/commits/017640a0759ebb4636c3b0f92e5ed9ed5b86a139
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfilezilla/default.nix           | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
index 367f1c9aadd3..cf83f539bfa2 100644
--- a/pkgs/development/libraries/libfilezilla/default.nix
+++ b/pkgs/development/libraries/libfilezilla/default.nix
@@ -1,14 +1,20 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchsvn, autoconf, automake, libtool, nettle, pkgconfig }:
 
 stdenv.mkDerivation rec {
   name = "libfilezilla-${version}";
-  version = "0.13.0";
+  version = "0.15.1";
 
-  src = fetchurl {
-    url = "http://download.filezilla-project.org/libfilezilla/${name}.tar.bz2";
-    sha256 = "0sk8kz2zrvf7kp9jrp3l4rpipv4xh0hg8d4h734xyag7vd03rjpz";
+  src = fetchsvn {
+    url = "https://svn.filezilla-project.org/svn/libfilezilla/tags/${version}";
+    sha256 = "0nhi75rr0hzql7533i78bkvnrjgh0dv5g5vfwfidjkli2xk9i867";
   };
 
+  buildInputs = [ autoconf automake libtool nettle pkgconfig ];
+
+  preConfigure = ''
+    autoreconf -i
+    '';
+
   meta = with stdenv.lib; {
     homepage = https://lib.filezilla-project.org/;
     description = "A modern C++ library, offering some basic functionality to build high-performing, platform-independent programs";
