From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.python-snoo: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Fri, 18 Dec 2026 23:03:39 +0000
Message-ID: <604439.patch.dc477c976dbc@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/dc477c976dbc2c4e95d7a56cfcc30d7e7dcc8749
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-snoo/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-snoo/default.nix b/pkgs/development/python-modules/python-snoo/default.nix
index 305f317d657b..c1a48e3d9aa5 100644
--- a/pkgs/development/python-modules/python-snoo/default.nix
+++ b/pkgs/development/python-modules/python-snoo/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-IbBNdtRZdXrN6dyR0cdKsrx3kxxBTUmfAxmuJy4p5x4=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail poetry-core==1.8.0 poetry-core
-  '';
+  pythonRelaxBuildSystem = [ "poetry-core" ];
 
   build-system = [ poetry-core ];
 
