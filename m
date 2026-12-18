From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.securesystemslib: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:58 +0000
Message-ID: <604439.patch.8be4c1138ebd@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/8be4c1138ebdaf212b0f57b3edae5af0d86b2f08
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/securesystemslib/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/securesystemslib/default.nix b/pkgs/development/python-modules/securesystemslib/default.nix
index 0c6dbd7fd5e9..1639b04e6156 100644
--- a/pkgs/development/python-modules/securesystemslib/default.nix
+++ b/pkgs/development/python-modules/securesystemslib/default.nix
@@ -40,10 +40,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-F4Knhj5yaXqxhObyNqTKxTwCeFDMBLrVTciGedXCXio=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"hatchling==1.32.4"' '"hatchling"'
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [ hatchling ];
 
