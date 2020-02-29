From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bump to wasilibc-20200319
Date: Sat, 29 Feb 2020 03:35:33 +0000
Message-ID: <81347.patch.6beb21dd6d16@nixpkgs.nixlore.dev>
In-Reply-To: <81347@nixpkgs.nixlore.dev>
References: <81347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81347/commits/6beb21dd6d16afa9075b318f5557fed996bf4b7e
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

caveat: the next commit causes compilation failure
---
 pkgs/development/libraries/wasilibc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index d63a2c8c24fa..088877b59620 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -1,12 +1,12 @@
 { stdenv, llvm-tools, fetchFromGitHub, lib }:
 
 stdenv.mkDerivation {
-  name = "wasilibc-20200227";
+  name = "wasilibc-20200319";
   src = fetchFromGitHub {
-    owner = "CraneStation";
+    owner = "WebAssembly";
     repo = "wasi-libc";
-    rev = "d9066a87c04748e7381695eaf01cc5c9a9c3003b";
-    sha256 = "0103bm6arj18sf8bm9lgj3b64aa2znflpjwca33jm83jpbf8h0ry";
+    rev = "9efc2f428358564fe64c374d762d0bfce1d92507";
+    sha256 = "1q6h9r1h7j3i3r8rj2mpjarqa69cbb7frbws3ij7y3x6nbp0znh7";
   };
 
   makeFlagsArray = stdenv.lib.optional stdenv.cc.isClang [
