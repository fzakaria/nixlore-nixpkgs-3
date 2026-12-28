From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.vulners: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:03 +0000
Message-ID: <608326.patch.c6505c007e52@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/c6505c007e52f7df4974d5092d5f326ebf646a78
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032003.DcV3dCh0POptJ9mOKDov5Xpu-F_DKHOF0CdgulT16F4@z>

---
 pkgs/development/python-modules/vulners/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
index 404c9fb6debf..dfb9d697c3af 100644
--- a/pkgs/development/python-modules/vulners/default.nix
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -34,10 +34,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-2KIPpxRYtKHFKia91G/EIcz9/Mu08fTqM6omgyP244U=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13.1,<0.14" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   pythonRelaxDeps = [
     "brotli"
