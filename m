From: "Tim Steinbach" <tsteinbach@trustwave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: 3.3.3 -> 3.3.9
Date: Mon, 21 Dec 2015 15:44:14 +0000
Message-ID: <11867.patch.b607b18055b7@nixpkgs.nixlore.dev>
In-Reply-To: <11867@nixpkgs.nixlore.dev>
References: <11867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11867/commits/b607b18055b7b6f9ff488d9c0751b3d15e77c070
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/apache-maven/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index ba8f2474f44e..96bbc2be0b27 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -2,7 +2,7 @@
 
 assert jdk != null;
 
-let version = "3.3.3"; in
+let version = "3.3.9"; in
 stdenv.mkDerivation rec {
   name = "apache-maven-${version}";
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${version}/binaries/${name}-bin.tar.gz";
-    sha256 = "0ya71kxx0isvdnxz3n0rcynlgjah06mvp5r039x61wxr5ahw939s";
+    sha256 = "6e3e9c949ab4695a204f74038717aa7b2689b1be94875899ac1b3fe42800ff82";
   };
 
   buildInputs = [ makeWrapper ];
