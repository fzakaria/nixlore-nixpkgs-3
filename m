From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: update to 6.4.3
Date: Thu, 26 Mar 2015 19:15:52 +0000
Message-ID: <7012.patch.64572320053c@nixpkgs.nixlore.dev>
In-Reply-To: <7012@nixpkgs.nixlore.dev>
References: <7012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7012/commits/64572320053c47d45524e8ca27056c720cc60000
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tribler/default.nix        | 37 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 5bc228f9a6b9..d232b713f2fb 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,33 +1,32 @@
-{ stdenv, fetchsvn, pythonPackages, makeWrapper, nettools
+{ stdenv, fetchgit, pythonPackages, makeWrapper, nettools, libtorrent
 , enablePlayer ? false, vlc ? null }:
 
-let rev = "25411"; in
+stdenv.mkDerivation rec {
+  name = "tribler-${version}";
+  version = "6.4.3";
 
-stdenv.mkDerivation {
-  name = "tribler-5.5.21-pre${rev}";
-
-  src = fetchsvn {
-    url = http://svn.tribler.org/abc/branches/release-5.5.x;
-    inherit rev;
-    sha256 = "17c9svy4zjchzihk6mf0kh4lnvaxjfmgfmimyby5w0d3cwbw49zx";
+  src = fetchgit {
+    url = https://github.com/Tribler/tribler.git;
+    rev = "refs/tags/v${version}";
+    sha256 = "0i7pwqd4yizbv2z6ckz6897dw21parl1mvml4yvn522ry6hgvk3k";
   };
 
   buildInputs = [ pythonPackages.python pythonPackages.wrapPython makeWrapper ];
 
   pythonPath =
-    [ pythonPackages.wxPython pythonPackages.curses pythonPackages.apsw
-      pythonPackages.setuptools pythonPackages.m2crypto pythonPackages.sqlite3
+    [ pythonPackages.wxPython pythonPackages.apsw
+      pythonPackages.m2crypto pythonPackages.sqlite3
+      pythonPackages.twisted pythonPackages.pil pythonPackages.gmpy
+      pythonPackages.pycrypto pythonPackages.pyasn1 pythonPackages.requests
+      pythonPackages.netifaces
+      libtorrent
     ];
 
   installPhase =
     ''
-      substituteInPlace Tribler/Core/NATFirewall/guessip.py \
-          --replace /bin/netstat ${nettools}/bin/netstat \
-          --replace /sbin/ifconfig ${nettools}/sbin/ifconfig
-    
       # Nasty hack; call wrapPythonPrograms to set program_PYTHONPATH.
       wrapPythonPrograms
-      
+
       mkdir -p $out/share/tribler
       cp -prvd Tribler $out/share/tribler/
 
@@ -41,9 +40,11 @@ stdenv.mkDerivation {
           ''}
     '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://www.tribler.org/;
     description = "A completely decentralised P2P filesharing client based on the Bittorrent protocol";
-    license = stdenv.lib.licenses.lgpl21;
+    license = licenses.lgpl21;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.offline ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c91c16251960..9a09403e7370 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11837,7 +11837,9 @@ let
 
   trezor-bridge = callPackage ../applications/networking/browsers/mozilla-plugins/trezor { };
 
-  tribler = callPackage ../applications/networking/p2p/tribler { };
+  tribler = callPackage ../applications/networking/p2p/tribler {
+    libtorrent = libtorrentRasterbar;
+  };
 
   tuxguitar = callPackage ../applications/editors/music/tuxguitar { };
 
