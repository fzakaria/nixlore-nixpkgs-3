From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solc: 0.4.1 -> 0.4.2
Date: Wed, 19 Oct 2016 17:40:36 +0000
Message-ID: <19697.patch.afa3a20d3bb4@nixpkgs.nixlore.dev>
In-Reply-To: <19697@nixpkgs.nixlore.dev>
References: <19697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19697/commits/afa3a20d3bb49acdb608e5d8d4e25d3e1749c8ac
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 62f26ae8ea33..40d7ef064323 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -1,18 +1,18 @@
 { stdenv, fetchFromGitHub, boost, cmake, jsoncpp }:
 
 stdenv.mkDerivation rec {
-  version = "0.4.1";
+  version = "0.4.2";
   name = "solc-${version}";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "solidity";
     rev = "v${version}";
-    sha256 = "0ww8s0dngx6sbjyz7pr14xl3bbmfzx3nwc8xd9fx8ddg9682cwry";
+    sha256 = "1d5x3psz8a9z9jnm30aspfvrpd9kblr14cn5vyl21p27x2vdlzr4";
   };
 
   patchPhase = ''
-    echo >commit_hash.txt 4fc6fc2ca59579fae2472df319c2d8d31fe5bde5
+    echo >commit_hash.txt af6afb0415761b53721f89c7f65064807f41cbd3
   '';
 
   buildInputs = [ boost cmake jsoncpp ];
