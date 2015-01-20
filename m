From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: 3.2.3 -> 3.2.5
Date: Tue, 20 Jan 2015 10:02:05 +0000
Message-ID: <5866.patch.fe6944e5bc80@nixpkgs.nixlore.dev>
In-Reply-To: <5866@nixpkgs.nixlore.dev>
References: <5866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5866/commits/fe6944e5bc8005dfb86c1432f6b9b01df80eec2a
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/apache-maven/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index 69dbf46bcddc..c69814c16ca7 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -2,14 +2,15 @@
 
 assert jdk != null;
 
-stdenv.mkDerivation {
-  name = "apache-maven-3.2.3";
+let version = "3.2.5"; in
+stdenv.mkDerivation rec {
+  name = "apache-maven-${version}";
 
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = mirror://apache/maven/maven-3/3.2.3/binaries/apache-maven-3.2.3-bin.tar.gz;
-    sha256 = "1vd81bhj68mhnkb0zlarshlk61i2n160pyxxmrc739p3vsm08gxz";
+    url = "mirror://apache/maven/maven-3/${version}/binaries/${name}-bin.tar.gz";
+    sha256 = "0md7fizam2lvl0b7fdlfjng6ywm283chmp382agzz4gmpmj046cc";
   };
 
   buildInputs = [ makeWrapper ];
