From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.extractcode-7z: add ngi team
Date: Mon, 28 Dec 2026 17:32:39 +0000
Message-ID: <608591.patch.12d84c71db1a@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/12d84c71db1a6afee353c8864c0354f383867a83
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173239.RiNCMwI57xxJl0hB4ER21tfgEypueyh3qDJWAHPOj1c@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/extractcode/7z.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8..c19b818753b0 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -6,7 +6,7 @@
   p7zip,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extractcode-7z";
   version = "21.5.31";
   format = "setuptools";
@@ -14,11 +14,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
   };
 
-  sourceRoot = "${src.name}/builtins/extractcode_7z-linux";
+  sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_7z-linux";
 
   propagatedBuildInputs = [ plugincode ];
 
@@ -44,7 +44,7 @@ buildPythonPackage rec {
       asl20
       lgpl21
     ];
-    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
-}
+})
