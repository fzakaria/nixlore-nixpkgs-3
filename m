From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.caido-server-auth: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:02 +0000
Message-ID: <607736.patch.db181a47109e@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/db181a47109ee04c9af861c392c61462c5e5555b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/caido-server-auth/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/caido-server-auth/default.nix b/pkgs/development/python-modules/caido-server-auth/default.nix
index 5894b83641b7..292fda3d867d 100644
--- a/pkgs/development/python-modules/caido-server-auth/default.nix
+++ b/pkgs/development/python-modules/caido-server-auth/default.nix
@@ -18,10 +18,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XuqlS9X4y4QMRK+jHLpiiuzMyEXJZScT7RAodHwxsHA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.8,<0.10.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
