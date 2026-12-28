From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.extractcode-libarchive: add ngi team
Date: Mon, 28 Dec 2026 17:32:41 +0000
Message-ID: <608591.patch.6227dcd82ab9@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/6227dcd82ab95e5544b54c4fe84af74ced0247d1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173241.mMjHcn6-XxhW2aD1qJTafb72-I8Yp8X7l36_LJ_46ns@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/extractcode/libarchive.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
index 1054a42423e9..2f7d5a7254d4 100644
--- a/pkgs/development/python-modules/extractcode/libarchive.nix
+++ b/pkgs/development/python-modules/extractcode/libarchive.nix
@@ -13,7 +13,7 @@
   plugincode,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extractcode-libarchive";
   version = "21.5.31";
   format = "setuptools";
@@ -21,11 +21,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
   };
 
-  sourceRoot = "${src.name}/builtins/extractcode_libarchive-linux";
+  sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_libarchive-linux";
 
   preBuild = ''
     pushd src/extractcode_libarchive/lib
@@ -57,7 +57,7 @@ buildPythonPackage rec {
       asl20
       bsd2
     ];
-    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
-}
+})
