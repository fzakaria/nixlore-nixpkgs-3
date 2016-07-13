From: "Wayne Scott" <wsc9tt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address some review comments.
Date: Wed, 13 Jul 2016 16:13:01 +0000
Message-ID: <16928.patch.30ab4dad0d1c@nixpkgs.nixlore.dev>
In-Reply-To: <16928@nixpkgs.nixlore.dev>
References: <16928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16928/commits/30ab4dad0d1cbfb879031e5af38a5eeb511c5c1d
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bitkeeper/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/bitkeeper/default.nix b/pkgs/applications/version-management/bitkeeper/default.nix
index 3e360e1b43ae..e847909147ba 100644
--- a/pkgs/applications/version-management/bitkeeper/default.nix
+++ b/pkgs/applications/version-management/bitkeeper/default.nix
@@ -2,14 +2,14 @@
  pkgconfig, libXft, fontconfig, pcre, libtomcrypt, libtommath, lz4, zlib}:
 
 stdenv.mkDerivation rec {
-  name = "bitkeeper-7.3ce";
-  base = "bk-7.3ce";
+  version = "7.3ce";
+  name = "bitkeeper-${version}";
   enableParallelBuilding = true;
   src = fetchurl {
-    url = "https://www.bitkeeper.org/downloads/7.3ce/${base}.tar.gz";
+    url = "https://www.bitkeeper.org/downloads/${version}/bk-${version}.tar.gz";
     sha256 = "13249636f4b5b39f1d64b9f6bf682ee2dce53db17cdd8aa4cd9019e65252cabb";
   };
-  sourceRoot = "${base}/src";
+  sourceRoot = "bk-${version}/src";
 
   buildInputs = [ perl gperf bison groff libXft pkgconfig
 	      pcre libtomcrypt libtommath lz4];
@@ -34,9 +34,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "BitKeeper";
+    description = "A distributed version control system";
     longDescription = ''
-BitKeeper is a fast, enterprise-ready, distributed SCM that scales up to very large projects and down to tiny ones.
+	BitKeeper is a fast, enterprise-ready, distributed SCM that scales up to very large projects and down to tiny ones.
     '';
     homepage = http://www.bitkeeper.org/;
     license = stdenv.lib.licenses.asl20;
