From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.axis: 75 -> 76
Date: Fri, 01 Jan 2027 11:47:03 +0000
Message-ID: <610117.patch.38df423cd97b@nixpkgs.nixlore.dev>
In-Reply-To: <610117@nixpkgs.nixlore.dev>
References: <610117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610117/commits/38df423cd97b271d4e8b58c9fd0af26b64fff88a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kane610/axis/releases/tag/v76
---
 pkgs/development/python-modules/axis/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index b82bacb69a6d..211c2d77830b 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "axis";
-  version = "75";
+  version = "76";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,14 +25,14 @@ buildPythonPackage (finalAttrs: {
     owner = "Kane610";
     repo = "axis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VQ1voiVwRGOvCN8gpMRfOxTgD0DTww6ir9tqUFfoxjo=";
+    hash = "sha256-LZe6qQm4nDwzXNi5u0EFAMcZ/iTerRBBOrS6XykzoWg=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==84.2.1" "setuptools" \
-      --replace-fail "wheel==0.48.0" "wheel"
-  '';
+  pythonRelaxBuildSystem = [ "setuptools" ];
+
+  pythonRemoveBuildSystem = [ "wheel" ];
+
+  pythonRelaxDeps = [ "packaging" ];
 
   build-system = [ setuptools ];
 
