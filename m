From: "Ryan Casey" <ryepdx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] Bump go-ethereum version to add recent vulnerability fixes.
Date: Thu, 11 Aug 2016 19:33:07 +0000
Message-ID: <17670.patch.a8fe43fe6710@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/a8fe43fe6710041ae3632384e090a0c56a70d9ab
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/go-ethereum.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/altcoins/go-ethereum.nix b/pkgs/applications/altcoins/go-ethereum.nix
index 999f565e42c2..3d330e373ceb 100644
--- a/pkgs/applications/altcoins/go-ethereum.nix
+++ b/pkgs/applications/altcoins/go-ethereum.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "go-ethereum-${version}";
-  version = "1.4.11";
+  version = "1.4.13";
   rev = "refs/tags/v${version}";
   goPackagePath = "github.com/ethereum/go-ethereum";
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     inherit rev;
     url = "https://${goPackagePath}";
-    sha256 = "0lflsx4sx9inb9z2x9qgp98pj623wp9h3c2bjah86zqy42qwwda1";
+    sha256 = "1z627c0kbrddy9j670fhkhsj4k11risbfyfv4wbgr6lvwv5agqsq";
   };
 
   buildPhase = ''
@@ -26,9 +26,11 @@ stdenv.mkDerivation rec {
     cp -v build/bin/* $out/bin
   '';
 
-  meta = {
-    homepage = "https://ethereum.github.io/go-ethereum/";
+  meta = with stdenv.lib; {
     description = "Official golang implementation of the Ethereum protocol";
+    homepage = "https://ethereum.github.io/go-ethereum/";
+    maintainers = with maintainers; [ ryepdx ];
     license = with lib.licenses; [ lgpl3 gpl3 ];
+    platforms = platforms.linux;
   };
 }
