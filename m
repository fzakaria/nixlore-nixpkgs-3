From: "Maxwell Huang-Hobbs" <mhuan13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glm@0.9.6.1 -> 0.9.8.4, include built glm.pc
Date: Mon, 20 Mar 2017 15:34:52 +0000
Message-ID: <24129.patch.a40d752044fd@nixpkgs.nixlore.dev>
In-Reply-To: <24129@nixpkgs.nixlore.dev>
References: <24129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24129/commits/a40d752044fda6da5705d414a12c8ca7dc2b8aba
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glm/default.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
index 0841990fa95d..1f7d8595c218 100644
--- a/pkgs/development/libraries/glm/default.nix
+++ b/pkgs/development/libraries/glm/default.nix
@@ -1,18 +1,29 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl, unzip, cmake }:
 
 stdenv.mkDerivation rec {
-  name = "glm-0.9.6.1";
+  version = "0.9.8.4";
+  name = "glm-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/ogl-math/${name}/${name}.zip";
-    sha256 = "1s1kpf9hpyq6bdf87nhlkxyr2ay0ip9wqicdma9h8yz4vs20r2hs";
+    url = "https://github.com/g-truc/glm/releases/download/${version}/${name}.zip";
+    sha256 = "1c9cflvx0b16qxh3izk6siqldp9q8qlrznk14br3jdyhnr2gbdx9";
   };
 
-  buildInputs = [ unzip ];
+  buildInputs = [ unzip cmake ];
 
   outputs = [ "out" "doc" ];
 
+  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
+
+  buildPhase = ''
+    set -x
+    cmake CMakeLists.txt -DCMAKE_INSTALL_PREFIX:PATH=$out
+  '';
+
   installPhase = ''
+    mkdir -p $out/lib/pkgconfig
+    cp glm.pc $out/lib/pkgconfig
+
     mkdir -p "$out/include"
     cp -r glm "$out/include"
 
@@ -33,3 +44,4 @@ stdenv.mkDerivation rec {
     maintainers = with stdenv.lib.maintainers; [ fuuzetsu ];
   };
 }
+
