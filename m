From: "Wayne Scott" <wscott@bitkeeper.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package for BitKeeper-7.3
Date: Wed, 13 Jul 2016 16:13:00 +0000
Message-ID: <16928.patch.8825638951f5@nixpkgs.nixlore.dev>
In-Reply-To: <16928@nixpkgs.nixlore.dev>
References: <16928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16928/commits/8825638951f59c8607c6b01e16a8a4e3a5b4017c
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to update URLs for tomcrypt and tommath libraries.
Updated tommath to a more recent version, but the one other
package in nixpkgs that uses it still works fine.
---
 .../version-management/bitkeeper/default.nix  | 48 +++++++++++++++++++
 .../libraries/libtomcrypt/default.nix         |  2 +-
 .../libraries/libtommath/default.nix          |  6 +--
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 54 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/version-management/bitkeeper/default.nix

diff --git a/pkgs/applications/version-management/bitkeeper/default.nix b/pkgs/applications/version-management/bitkeeper/default.nix
new file mode 100644
index 000000000000..3e360e1b43ae
--- /dev/null
+++ b/pkgs/applications/version-management/bitkeeper/default.nix
@@ -0,0 +1,48 @@
+{stdenv, fetchurl, perl, gperf, bison, groff,
+ pkgconfig, libXft, fontconfig, pcre, libtomcrypt, libtommath, lz4, zlib}:
+
+stdenv.mkDerivation rec {
+  name = "bitkeeper-7.3ce";
+  base = "bk-7.3ce";
+  enableParallelBuilding = true;
+  src = fetchurl {
+    url = "https://www.bitkeeper.org/downloads/7.3ce/${base}.tar.gz";
+    sha256 = "13249636f4b5b39f1d64b9f6bf682ee2dce53db17cdd8aa4cd9019e65252cabb";
+  };
+  sourceRoot = "${base}/src";
+
+  buildInputs = [ perl gperf bison groff libXft pkgconfig
+	      pcre libtomcrypt libtommath lz4];
+
+  postPatch = ''
+	substituteInPlace port/unix_platform.sh \
+		--replace /bin/rm rm
+	substituteInPlace ./undo.c \
+		--replace /bin/cat cat
+  '';
+
+  buildPhase = ''
+    make -j6 V=1 p
+    make image
+  '';
+
+  installPhase = ''
+    ./utils/bk-* $out/bitkeeper
+    mkdir -p $out/bin
+    $out/bitkeeper/bk links $out/bin
+    chmod g-w $out
+  '';
+
+  meta = {
+    description = "BitKeeper";
+    longDescription = ''
+BitKeeper is a fast, enterprise-ready, distributed SCM that scales up to very large projects and down to tiny ones.
+    '';
+    homepage = http://www.bitkeeper.org/;
+    license = stdenv.lib.licenses.asl20;
+    platforms = with stdenv.lib.platforms; all;
+    maintainers = [
+      stdenv.lib.maintainers.wscott
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
index e960f5ef57f3..896c907bbc85 100644
--- a/pkgs/development/libraries/libtomcrypt/default.nix
+++ b/pkgs/development/libraries/libtomcrypt/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation {
   name = "libtomcrypt-1.17";
 
   src = fetchurl {
-    url = "http://libtom.org/files/crypt-1.17.tar.bz2";
+    url = "https://github.com/libtom/libtomcrypt/releases/download/1.17/crypt-1.17.tar.bz2";
     sha256 = "e33b47d77a495091c8703175a25c8228aff043140b2554c08a3c3cd71f79d116";
   };
 
diff --git a/pkgs/development/libraries/libtommath/default.nix b/pkgs/development/libraries/libtommath/default.nix
index d76237e141d3..8e9b79b39d3b 100644
--- a/pkgs/development/libraries/libtommath/default.nix
+++ b/pkgs/development/libraries/libtommath/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, libtool}:
 
 stdenv.mkDerivation {
-  name = "libtommath-0.39";
+  name = "libtommath-1.0";
   
   src = fetchurl {
-    url = http://math.libtomcrypt.com/files/ltm-0.39.tar.bz2;
-    sha256 = "1kjx8rrw62nanzc5qp8fj6r3ybhw8ca60ahkyb70f10aiij49zs2";
+    url = https://github.com/libtom/libtommath/releases/download/v1.0/ltm-1.0.tar.xz;
+    sha256 = "0v5mpd8zqjfs2hr900w1mxifz23xylyjdqyx1i1wl7q9xvwpsflr";
   };
 
   buildInputs = [libtool];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cedc20c020b1..4bfaaf7f31d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12206,6 +12206,8 @@ in
 
   bibletime = callPackage ../applications/misc/bibletime { };
 
+  bitkeeper = callPackage ../applications/version-management/bitkeeper { };
+
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee { };
   bitlbee-plugins = callPackage ../applications/networking/instant-messengers/bitlbee/plugins.nix { };
 
