From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solc: make cmake a nativeBuildInput
Date: Wed, 30 Aug 2017 07:17:40 +0000
Message-ID: <28732.patch.c91faa842bc0@nixpkgs.nixlore.dev>
In-Reply-To: <28732@nixpkgs.nixlore.dev>
References: <28732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28732/commits/c91faa842bc00326445269085dfa42e4f4f77142
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 65539198b65e..43d10bbfb93d 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -33,7 +33,8 @@ stdenv.mkDerivation {
     "-DBoost_USE_STATIC_LIBS=OFF"
   ];
 
-  buildInputs = [ boost cmake z3 ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost z3 ];
 
   meta = {
     description = "Compiler for Ethereum smart contract language Solidity";
