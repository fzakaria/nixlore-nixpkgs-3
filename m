From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.cctools: remove openssl dependency
Date: Mon, 12 Dec 2016 15:08:05 +0000
Message-ID: <21101.patch.239b1eef45cd@nixpkgs.nixlore.dev>
In-Reply-To: <21101@nixpkgs.nixlore.dev>
References: <21101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21101/commits/239b1eef45cd746dd5a867e8859a618c8146fd8a
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/cctools/port.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index 41fb090710cb..a80c72e36564 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -15,7 +15,7 @@ let
       sha256 = "0bzyabzr5dvbxglr74d0kbrk2ij5x7s5qcamqi1v546q1had1wz1";
     };
 
-    buildInputs = [ autoconf automake libtool_2 openssl libuuid ] ++
+    buildInputs = [ autoconf automake libtool_2 libuuid ] ++
       # Only need llvm and clang if the stdenv isn't already clang-based (TODO: just make a stdenv.cc.isClang)
       stdenv.lib.optionals (!stdenv.isDarwin) [ llvm clang ] ++
       stdenv.lib.optionals stdenv.isDarwin [ libcxxabi libobjc ];
@@ -73,12 +73,14 @@ let
       popd
     '';
 
-    meta = {
+    meta = with stdenv.lib; {
       homepage = "http://www.opensource.apple.com/source/cctools/";
       description = "Mac OS X Compiler Tools (cross-platform port)";
-      license = stdenv.lib.licenses.apsl20;
+      license = licenses.apsl20;
+      maintainers = with maintainers; [ copumpkin lnl7 ];
     };
   };
+
 in {
   native = stdenv.mkDerivation (baseParams // {
     # A hack for now...
