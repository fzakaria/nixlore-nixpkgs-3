From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitAndTools.git-dit: don't take dependencies from `pkgs`
Date: Sat, 14 Oct 2017 21:02:04 +0000
Message-ID: <30425.patch.b9ce37ad200c@nixpkgs.nixlore.dev>
In-Reply-To: <30425@nixpkgs.nixlore.dev>
References: <30425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30425/commits/b9ce37ad200c3fff484195a92981efec1d757054
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-dit/default.nix         | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
index bc90fc3a0699..d68430714deb 100644
--- a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
@@ -1,6 +1,12 @@
 { stdenv
-, pkgs
 , fetchFromGitHub
+, openssl
+, gcc
+, zlib
+, libssh
+, cmake
+, perl
+, pkgconfig
 , rustPlatform
 }:
 
@@ -19,11 +25,14 @@ buildRustPackage rec {
 
   depsSha256 = "1z2n3z5wkh5z5vc976yscq77fgjszwzwlrp7g17hmsbhzx6x170h";
 
-  buildInputs = with pkgs; [
-    openssl
-    gcc
+  nativeBuildInputs = [
     cmake
     pkgconfig
+    perl
+  ];
+
+  buildInputs = [
+    openssl
     libssh
     zlib
   ];
@@ -34,6 +43,4 @@ buildRustPackage rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ profpatsch matthiasbeyer ];
   };
-
-
 }
