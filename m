From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-modules: enables support for pypy in sphinxcontrib-plantuml
Date: Mon, 09 Mar 2015 11:33:51 +0000
Message-ID: <6728.patch.cee5ce177b5d@nixpkgs.nixlore.dev>
In-Reply-To: <6728@nixpkgs.nixlore.dev>
References: <6728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6728/commits/cee5ce177b5dc0373166bd277be9f48152ef9b2f
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the issue #6548 is closed thanks to iElectric we can now use
sphinxcontrib-plantuml with pypy.
---
 pkgs/top-level/python-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fbb4ccbe075..f91ba7e9ebf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10539,9 +10539,6 @@ let
   sphinxcontrib_plantuml = buildPythonPackage (rec {
     name = "sphinxcontrib-plantuml-0.5";
 
-    # See issue #6548
-    disabled = isPyPy;
-
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/s/sphinxcontrib-plantuml/${name}.tar.gz";
       md5 = "4a8840fe3475a19c2af3fa877ab9d296";
