From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] vulkan-loader: fix evaluation without source
Date: Sun, 25 Sep 2016 00:35:23 +0000
Message-ID: <18940.patch.e32090412d7b@nixpkgs.nixlore.dev>
In-Reply-To: <18940@nixpkgs.nixlore.dev>
References: <18940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18940/commits/e32090412d7b01b6a9d869d8df0ec3cadbac6e80
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/vulkan-loader/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 4dc59bddb6d8..cd2ac3924580 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -11,13 +11,8 @@ let
     rev = "sdk-${version}";
     sha256 = "157m746hc76xrxd3qq0f44f5dy7pjbz8cx74ykqrlbc7rmpjpk58";
   };
-  getRev = name: builtins.substring 0 40 (builtins.readFile "${src}/${name}_revision");
 in
 
-assert getRev "spirv-tools" == spirv-tools.src.rev;
-assert getRev "spirv-headers" == spirv-tools.headers.rev;
-assert getRev "glslang" == glslang.src.rev;
-
 stdenv.mkDerivation rec {
   name = "vulkan-loader-${version}";
   inherit version src;
@@ -31,6 +26,15 @@ stdenv.mkDerivation rec {
     "-DBUILD_WSI_WAYLAND_SUPPORT=ON" # XLIB/XCB supported by default
   ];
 
+  preConfigure = ''
+    checkRev() {
+      [ "$2" = $(cat "$1_revision") ] || (echo "ERROR: dependency $1 is revision $2 but should be revision" $(cat "$1_revision") && exit 1)
+    }
+    checkRev spirv-tools "${spirv-tools.src.rev}"
+    checkRev spirv-headers "${spirv-tools.headers.rev}"
+    checkRev glslang "${glslang.src.rev}"
+  '';
+
   installPhase = ''
     mkdir -p $out/lib
     mkdir -p $out/bin
