From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.myst-nb: relax flit-core dependency
Date: Sat, 02 Jan 2027 03:40:52 +0000
Message-ID: <610416.patch.03ac1822d535@nixpkgs.nixlore.dev>
In-Reply-To: <610416@nixpkgs.nixlore.dev>
References: <610416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610416/commits/03ac1822d5356e89bd7d61a1c54c0d33546205cd
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/myst-nb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
index 7d505c0fcfd7..b40d88e71dfd 100644
--- a/pkgs/development/python-modules/myst-nb/default.nix
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
     "myst_nb"
     "myst_nb.sphinx_ext"
   ];
+  pythonRelaxBuildSystem = [ "flit-core" ];
 
   meta = {
     description = "Jupyter Notebook Sphinx reader built on top of the MyST markdown parser";
