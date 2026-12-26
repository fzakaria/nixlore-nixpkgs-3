From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.aio-ownet: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:48 +0000
Message-ID: <607736.patch.21d2f2baae8b@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/21d2f2baae8b886ab71ffb8ac55580c6869b268a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-ownet/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aio-ownet/default.nix b/pkgs/development/python-modules/aio-ownet/default.nix
index ba0fea440391..a0fdd5d81f7d 100644
--- a/pkgs/development/python-modules/aio-ownet/default.nix
+++ b/pkgs/development/python-modules/aio-ownet/default.nix
@@ -20,10 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-+RIfCtLQu2OBBlj5Lcd7/iiXMuSlvJq3EcXBaXw4T1I=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.21,<0.13" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
