From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solc: 0.4.4 -> 0.4.6
Date: Mon, 05 Dec 2016 10:24:47 +0000
Message-ID: <20915.patch.a63732ef9557@nixpkgs.nixlore.dev>
In-Reply-To: <20915@nixpkgs.nixlore.dev>
References: <20915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20915/commits/a63732ef9557c3f4baa74bf659efe4df6cd2ecf6
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 928de23f04b5..e38983cea6ed 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -1,18 +1,17 @@
-{ stdenv, fetchFromGitHub, boost, cmake, jsoncpp }:
+{ stdenv, fetchgit, boost, cmake, jsoncpp }:
 
 stdenv.mkDerivation rec {
-  version = "0.4.4";
+  version = "0.4.6";
   name = "solc-${version}";
 
-  src = fetchFromGitHub {
-    owner = "ethereum";
-    repo = "solidity";
-    rev = "v${version}";
-    sha256 = "150prr7m0jnx3vhq0wy3avzsijxd3pn7c8jxdvf6jkcc408dgn6z";
+  src = fetchgit {
+    url = "https://github.com/ethereum/solidity";
+    rev = "2dabbdf06f414750ef0425c664f861aeb3e470b8";
+    sha256 = "0q1dvizx60f7l97w8241wra7vpghimc9x7gzb18vn34sxv4bqy9g";
   };
 
   patchPhase = ''
-    echo >commit_hash.txt 4633f3def897db0f91237f98cf46e5d84fb05e61
+    echo >commit_hash.txt 2dabbdf06f414750ef0425c664f861aeb3e470b8
   '';
 
   buildInputs = [ boost cmake jsoncpp ];
