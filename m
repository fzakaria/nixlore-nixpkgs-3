From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.python-snoo: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Sun, 27 Dec 2026 01:20:36 +0000
Message-ID: <607841.patch.a76aa6ee0631@nixpkgs.nixlore.dev>
In-Reply-To: <607841@nixpkgs.nixlore.dev>
References: <607841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607841/commits/a76aa6ee06313a285f3d601ad9ac4c22a90425e7
X-GitHub-Login: bengsparks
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
 
