From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urbit: 2016-06-02 -> 2016-11-01
Date: Mon, 05 Dec 2016 12:46:46 +0000
Message-ID: <20922.patch.72aed8a1ee28@nixpkgs.nixlore.dev>
In-Reply-To: <20922@nixpkgs.nixlore.dev>
References: <20922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20922/commits/72aed8a1ee2896aef64d690dbd22f502774100e9
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index cbe9416ee8ae..0c5a8a1e46cc 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,21 +1,21 @@
 { stdenv, fetchFromGitHub, gcc, gmp, libsigsegv, openssl, automake, autoconf, ragel,
-  cmake, re2c, libtool, ncurses, perl, zlib, python2 }:
+  cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
 
 stdenv.mkDerivation rec {
 
   name = "urbit-${version}";
-  version = "2016-06-02";
+  version = "2016-11-01";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "8c113559872e4a97bce3f3ee5b370ad9545c7459";
-    sha256 = "055qdpp4gm0v04pddq4380pdsi0gp2ybgv1d2lchkhwsnjyl46jl";
+    rev = "83a74d475772b623c81f06fa46af675d121b6263";
+    sha256 = "0hs87ilmdjwi0jjl38nga1kvc2kzfyvf999hcwx5qan8ds1qlp2a";
   };
 
   buildInputs = with stdenv.lib; [
     gcc gmp libsigsegv openssl automake autoconf ragel cmake re2c libtool
-    ncurses perl zlib python2
+    ncurses perl zlib python2 curl
   ];
 
   # uses 'readdir_r' deprecated by glibc 2.24
