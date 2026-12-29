From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.deal: relax flit core
Date: Tue, 29 Dec 2026 20:30:46 +0000
Message-ID: <609096.patch.71db0085fd1b@nixpkgs.nixlore.dev>
In-Reply-To: <609096@nixpkgs.nixlore.dev>
References: <609096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609096/commits/71db0085fd1b1e0b73614fc1747d5b41b12ae16b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build with newer flit-core

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/deal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index c08090266e7b..9871d464fb23 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [
     astroid
     deal-solver
