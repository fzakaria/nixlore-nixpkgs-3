From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.flask-principal: fix build with flit-core 4.2
Date: Sat, 26 Dec 2026 20:32:29 +0000
Message-ID: <607759.patch.3447c9dfb9f4@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/3447c9dfb9f42a812e4e0e823381490fda6a6c0d
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/358307623

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/flask-principal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/flask-principal/default.nix b/pkgs/development/python-modules/flask-principal/default.nix
index 6812359b1c43..47aee3f4daf5 100644
--- a/pkgs/development/python-modules/flask-principal/default.nix
+++ b/pkgs/development/python-modules/flask-principal/default.nix
@@ -19,6 +19,12 @@ buildPythonPackage rec {
     hash = "sha256-macg0+NJSJlhvWA3T7eYF/xXDA4VgzHL7/4IONWLej8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace-fail 'author = [{ name = "Ali Afshar" }]' 'authors = [{ name = "Ali Afshar" }]' \
+    --replace-fail 'requires = ["flit_core<4"]' 'requires = ["flit_core"]'
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
