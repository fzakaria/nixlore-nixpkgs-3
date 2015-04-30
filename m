From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs: arangodb 2.5.2 -> 2.5.3
Date: Thu, 30 Apr 2015 14:50:22 +0000
Message-ID: <7647.patch.5f9ee33df53d@nixpkgs.nixlore.dev>
In-Reply-To: <7647@nixpkgs.nixlore.dev>
References: <7647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7647/commits/5f9ee33df53d1c24a7c37a92f5c0b4cfe2dbc0ee
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 847d56b1f0aa..4ff12f630c9b 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,13 +1,14 @@
-{ stdenv, fetchgit, openssl, zlib, python, gyp, bash, go, readline }:
+{ stdenv, fetchFromGitHub, openssl, zlib, python, gyp, bash, go, readline }:
 
 stdenv.mkDerivation rec {
-  version = "2.5.2";
+  version = "2.5.3";
   name    = "arangodb-${version}";
 
-  src = fetchgit {
-    url = https://github.com/arangodb/arangodb.git;
-    rev = "refs/tags/v${version}";
-    sha256 = "04l9palmh0jwbylapsss7d1s0h54wb6kng30zqsl3dq9l91ii6s0";
+  src = fetchFromGitHub {
+    repo = "arangodb";
+    owner = "arangodb";
+    rev = "67d995aa22ea341129398326fa10c5f6c14e94e9";
+    sha256 = "1v07fghf2jd2mvkfqhag0xblf6sxw7kx9kmhs2xpyrpns58lirvc";
   };
 
   buildInputs = [
