From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.aiohttp-asgi-connector: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:51 +0000
Message-ID: <607736.patch.4188c31a6168@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/4188c31a6168c6c3a525df77dd0998b3b4fb99d9
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-asgi-connector/default.nix        | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
index 0646e653965b..f2a54129e5ef 100644
--- a/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
+++ b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
@@ -23,10 +23,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-tL17gBNYHnHKvG0nK4XmxBM9EjrmfpaNSkdZkLzjrCg=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.18,<0.13.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
