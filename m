From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.sphinx-notfound-page: substituteInPlace -> pythonRelaxBuildSystem for flit_core
Date: Mon, 28 Dec 2026 03:20:27 +0000
Message-ID: <608326.patch.684b83b45eca@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/684b83b45eca3ae8014b30ce6276dbe8faba2218
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032027.0xeGwvodjZgmm98YlqlCn1UQuansxFlzoXhsqlhfgAk@z>

---
 .../python-modules/sphinx-notfound-page/default.nix          | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-notfound-page/default.nix b/pkgs/development/python-modules/sphinx-notfound-page/default.nix
index 3483ff4b8f7d..dfe54399183e 100644
--- a/pkgs/development/python-modules/sphinx-notfound-page/default.nix
+++ b/pkgs/development/python-modules/sphinx-notfound-page/default.nix
@@ -32,10 +32,7 @@ buildPythonPackage rec {
     hash = "sha256-KkdbK8diuQtZQk6FC9xDK/U7mfRBwwUmXp4YYuKueLQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'flit_core >=3.2,<4' flit_core
-  '';
+  pythonRelaxBuildSystem = [ "flit_core" ];
 
   nativeBuildInputs = [
     flit-core
