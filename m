From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.numpy-typing-compat: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:57 +0000
Message-ID: <607736.patch.1d64d0cb4900@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/1d64d0cb4900be591419ada3bedff4304f7f0fe2
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-typing-compat/default.nix            | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
index 442244fbc4d9..04bf2c233e88 100644
--- a/pkgs/development/python-modules/numpy-typing-compat/default.nix
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -17,9 +17,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   # uv_build specified with lower and upper bounds, but we're past the upper bound
-  postPatch = ''
-    sed -i 's/uv_build[<>=0-9.,]*[0-9]/uv_build/g' pyproject.toml
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
