From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aioambient: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Sun, 27 Dec 2026 01:20:33 +0000
Message-ID: <607841.patch.deac28b7671d@nixpkgs.nixlore.dev>
In-Reply-To: <607841@nixpkgs.nixlore.dev>
References: <607841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607841/commits/deac28b7671dff79fd046008a51c2aa6a2bcad89
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioambient/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioambient/default.nix b/pkgs/development/python-modules/aioambient/default.nix
index 6553e5e80836..15a607b63990 100644
--- a/pkgs/development/python-modules/aioambient/default.nix
+++ b/pkgs/development/python-modules/aioambient/default.nix
@@ -27,10 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-F1c2S0c/CWHeCd24Zc8ib3aPR7yj9gCPBJpmpgoddQY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail poetry-core==2.0.1 poetry-core
-  '';
+  pythonRelaxBuildSystem = [ "poetry-core" ];
 
   build-system = [ poetry-core ];
 
