From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solc: 0.4.2 -> 0.4.4
Date: Wed, 02 Nov 2016 15:47:04 +0000
Message-ID: <20098.patch.8bae051c72d7@nixpkgs.nixlore.dev>
In-Reply-To: <20098@nixpkgs.nixlore.dev>
References: <20098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20098/commits/8bae051c72d70f9ebd53335615d326349dcfd424
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 40d7ef064323..928de23f04b5 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -1,18 +1,18 @@
 { stdenv, fetchFromGitHub, boost, cmake, jsoncpp }:
 
 stdenv.mkDerivation rec {
-  version = "0.4.2";
+  version = "0.4.4";
   name = "solc-${version}";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "solidity";
     rev = "v${version}";
-    sha256 = "1d5x3psz8a9z9jnm30aspfvrpd9kblr14cn5vyl21p27x2vdlzr4";
+    sha256 = "150prr7m0jnx3vhq0wy3avzsijxd3pn7c8jxdvf6jkcc408dgn6z";
   };
 
   patchPhase = ''
-    echo >commit_hash.txt af6afb0415761b53721f89c7f65064807f41cbd3
+    echo >commit_hash.txt 4633f3def897db0f91237f98cf46e5d84fb05e61
   '';
 
   buildInputs = [ boost cmake jsoncpp ];
