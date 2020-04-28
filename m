From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: 1efbcb -> 20200303
Date: Tue, 28 Apr 2020 08:49:43 +0000
Message-ID: <86182.patch.6b7c5532fe9f@nixpkgs.nixlore.dev>
In-Reply-To: <86182@nixpkgs.nixlore.dev>
References: <86182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86182/commits/6b7c5532fe9f2cbad2512017f09a9f70c1499dd2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libhdhomerun/default.nix        | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
index bcab7faa4127..ba7ce2aab1d3 100644
--- a/pkgs/development/libraries/libhdhomerun/default.nix
+++ b/pkgs/development/libraries/libhdhomerun/default.nix
@@ -1,18 +1,26 @@
-{ stdenv, fetchgit }:
+{ stdenv, fetchFromGitHub, fetchpatch }:
 
 stdenv.mkDerivation {
-  name = "libhdhomerun-1efbcb";
+  pname = "libhdhomerun";
+  version = "20200303";
 
-  src = fetchgit {
-    url = "git://github.com/Silicondust/libhdhomerun.git";
-    rev = "1efbcb2b87b17a82f2b3d873d1c9cc1c6a3a9b77";
-    sha256 = "11iyrfs98xb50n9iqnwfphmmnn5w3mq2l9cjjpf8qp29cvs33cgy";
+  src = fetchFromGitHub {
+    owner = "Silicondust";
+    repo = "libhdhomerun";
+    # repo does not use tagged releases
+    rev = "64aa1606b58e9654385333031c5d7bf02989bf49";
+    sha256 = "0151n9f845k7l3ha2bwr67n4csj83qmygmlhy1zf8q9hvp6y8ia4";
   };
 
-  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
-    substituteInPlace Makefile --replace "gcc" "cc"
-    substituteInPlace Makefile --replace "-arch i386" ""
-  '';
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  patches = [
+    # https://github.com/Silicondust/libhdhomerun/pull/27
+    (fetchpatch {
+      url = "https://github.com/Silicondust/libhdhomerun/commit/2845a5d9a13d51f0028087abd0c745bad53a1390.patch";
+      sha256 = "1jsy69447fsiwg3qmlx84zbxxh28pzknjz1h5wr54pmmwqlhcjp2";
+    })
+  ];
 
   installPhase = ''
     mkdir -p $out/{bin,lib,include/hdhomerun}
