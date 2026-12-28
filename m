From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.weblate-fonts: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:04 +0000
Message-ID: <608326.patch.d643dbb4a555@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/d643dbb4a5553fc4d5d1cc304018fa60e773579f
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032004.0dzJ4LR6UgK76U9mXA2Leqdq5eGNCjWUhy38NE-MQ-I@z>

---
 pkgs/development/python-modules/weblate-fonts/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-fonts/default.nix b/pkgs/development/python-modules/weblate-fonts/default.nix
index 16ebaa69bdbc..c48f4fb2c0da 100644
--- a/pkgs/development/python-modules/weblate-fonts/default.nix
+++ b/pkgs/development/python-modules/weblate-fonts/default.nix
@@ -19,12 +19,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-JFnLi7ezme3yNo8e0Xjmvf/ejSaeTzzaJD5CMK4I9QM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        "uv_build>=0.9.15,<0.10.0" \
-        "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
