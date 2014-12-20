From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] update tribler
Date: Sat, 20 Dec 2014 21:44:41 +0000
Message-ID: <5418.patch.28155e4d270c@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/28155e4d270c77f68a4dce720c7f034bb2abf373
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tribler/default.nix        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 5bc228f9a6b9..33115fd43339 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,15 +1,14 @@
-{ stdenv, fetchsvn, pythonPackages, makeWrapper, nettools
+{ stdenv, fetchurl, pythonPackages, makeWrapper, nettools
 , enablePlayer ? false, vlc ? null }:
 
-let rev = "25411"; in
+let ver = "6.4.0"; in
 
 stdenv.mkDerivation {
-  name = "tribler-5.5.21-pre${rev}";
+  name = "tribler-${ver}";
 
-  src = fetchsvn {
-    url = http://svn.tribler.org/abc/branches/release-5.5.x;
-    inherit rev;
-    sha256 = "17c9svy4zjchzihk6mf0kh4lnvaxjfmgfmimyby5w0d3cwbw49zx";
+  src = fetchurl {
+    url = "https://github.com/Tribler/tribler/archive/v${ver}.tar.gz";
+    sha256 = "03wsdlx4hnpc6ryxy872rkf9vhgzasgil9801l1p9ar0swdcyqrz";
   };
 
   buildInputs = [ pythonPackages.python pythonPackages.wrapPython makeWrapper ];
@@ -17,13 +16,14 @@ stdenv.mkDerivation {
   pythonPath =
     [ pythonPackages.wxPython pythonPackages.curses pythonPackages.apsw
       pythonPackages.setuptools pythonPackages.m2crypto pythonPackages.sqlite3
+      pythonPackages.twisted pytonPackages.dispersy
     ];
 
   installPhase =
     ''
-      substituteInPlace Tribler/Core/NATFirewall/guessip.py \
-          --replace /bin/netstat ${nettools}/bin/netstat \
-          --replace /sbin/ifconfig ${nettools}/sbin/ifconfig
+      #substituteInPlace Tribler/Core/NATFirewall/guessip.py \
+      #    --replace /bin/netstat ${nettools}/bin/netstat \
+      #    --replace /sbin/ifconfig ${nettools}/sbin/ifconfig
     
       # Nasty hack; call wrapPythonPrograms to set program_PYTHONPATH.
       wrapPythonPrograms
