From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] libosmocore: 0.9.0 -> 0.9.6
Date: Wed, 12 Jul 2017 22:07:04 +0000
Message-ID: <27344.patch.b32e8ce7d7ad@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344/commits/b32e8ce7d7ad3b9452e45fa09c6011cd028442ed
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add new required talloc, python2 inputs; enableParallelBuilding
---
 .../applications/misc/libosmocore/default.nix | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/libosmocore/default.nix b/pkgs/applications/misc/libosmocore/default.nix
index 47bcbb6fce91..17a13d7c49c4 100644
--- a/pkgs/applications/misc/libosmocore/default.nix
+++ b/pkgs/applications/misc/libosmocore/default.nix
@@ -1,25 +1,31 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pcsclite, pkgconfig
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+, pcsclite, talloc, python2
 }:
 
 stdenv.mkDerivation rec {
   name = "libosmocore-${version}";
-  version = "0.9.0";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "libosmocore";
-    rev = "8649d57f507d359c99a89654aac7e19ce22db282";
-    sha256 = "08mcpy9ljwb1i3l4cmlwn024q2psk5gg9f0ylgh99hy1ffx0n7am";
+    rev = "3cc757df1822114bf446dc2d5f6a95da92321a25";
+    sha256 = "0dk7065qcy2kjra0p8q2124p73jcyvvzz3cmhid1kx5scyxmr017";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  propagatedBuildInputs = [
+    talloc
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook pkgconfig
+  ];
+
   buildInputs = [
-    pcsclite
+    pcsclite python2
   ];
 
-  preConfigure = ''
-    autoreconf -i -f
-  '';
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     description = "libosmocore";
