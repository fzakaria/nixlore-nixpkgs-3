From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myst-nb: relax flit-core dependency
Date: Sat, 02 Jan 2027 03:41:39 +0000
Message-ID: <610418.patch.76071275f95c@nixpkgs.nixlore.dev>
In-Reply-To: <610418@nixpkgs.nixlore.dev>
References: <610418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610418/commits/76071275f95cfb005f1ce6fbb809f9d6af719107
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
