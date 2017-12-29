From: "Adam Fidel" <refuse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change fetchurl to fetchFromGitHub and update license
Date: Fri, 29 Dec 2017 01:32:14 +0000
Message-ID: <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
In-Reply-To: <33155@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155/commits/2ec2408bef89eea4ade7b93a7409fabfdc9511c7
X-GitHub-Login: ledif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fastpbkdf2/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
index f1fca014b875..e781e2aab838 100644
--- a/pkgs/development/libraries/fastpbkdf2/default.nix
+++ b/pkgs/development/libraries/fastpbkdf2/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchurl, openssl }:
+{ stdenv, fetchFromGitHub, openssl }:
 
 stdenv.mkDerivation {
   name = "fastpbkdf2-1.0.0";
   
-  src = fetchurl {
-    url = https://github.com/ctz/fastpbkdf2/archive/v1.0.0.tar.gz;
-    sha256 = "492874e2088dd38cfa74b1b3a99c0b907ecb8da96c656e618353a2e825b8c152";
+  src = fetchFromGitHub {
+    owner = "ctz";
+    repo = "fastpbkdf2";
+    rev = "v1.0.0";
+    sha256 = "09ax0h4ik3vhvp3s98lic93l3g9f4v1jkr5k6z4g1lvm7s3lrha2";
   };
   
   buildInputs = [ openssl ];
@@ -23,7 +25,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "A fast PBKDF2-HMAC-{SHA1,SHA256,SHA512} implementation in C";
     homepage = https://github.com/ctz/fastpbkdf2;
-    licenses = licenses.cc0;
+    license = licenses.cc0;
     maintainers = with maintainers; [ ledif ];
   };
 }
