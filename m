From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.optype: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:35:00 +0000
Message-ID: <607736.patch.aeb5ed13f0db@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/aeb5ed13f0db44417e8d87b1c4801b41a23acad5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optype/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index 881ae849e15f..b41bcef00be9 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -25,9 +25,10 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace tests/numpy/test_any_array.py \
       --replace-fail "np.timedelta64(0)" "np.timedelta64(0, \"s\")"
-    sed -i 's/uv_build[<>=0-9.,]*[0-9]/uv_build/g' pyproject.toml
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
   build-system = [
     uv-build
   ];
