From: "cdyson37" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/python-modules/pydot_ng/default.nix
Date: Mon, 08 Jul 2019 21:37:38 +0000
Message-ID: <64462.patch.24bd58135f6b@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462/commits/24bd58135f6bb66d3fec18042363927788f8c9b6
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pydot_ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index f1aaf7c34987..fbb9fdf8caf8 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   checkInputs = [ pytest unittest2 mock ];
   propagatedBuildInputs = [ pkgs.graphviz pyparsing ];
 
-  checkPhase = "py.test test";
+  checkPhase = "pytest test";
 
   meta = with stdenv.lib; {
     homepage = "https://pypi.python.org/pypi/pydot-ng";
