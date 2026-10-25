From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.marantz-rs232: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:38:41 +0000
Message-ID: <578642.patch.04783f08d8f7@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/04783f08d8f77a23a3b0acede6303fef6696492e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marantz-rs232/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/marantz-rs232/default.nix b/pkgs/development/python-modules/marantz-rs232/default.nix
index ed7c7a31dcac..4b508eb02be3 100644
--- a/pkgs/development/python-modules/marantz-rs232/default.nix
+++ b/pkgs/development/python-modules/marantz-rs232/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-DZywA/cbPXpdARJ3c2umy1Kmhu8g5Uq1aSumMGlZxSA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build>=0.8.4"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
