From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pthon3Packages.perfplot: fix build
Date: Sat, 26 Dec 2026 20:23:54 +0000
Message-ID: <607755.patch.2889356c4cc0@nixpkgs.nixlore.dev>
In-Reply-To: <607755@nixpkgs.nixlore.dev>
References: <607755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607755/commits/2889356c4cc0a7b25c0c58e09dbcae795b00a4cc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perfplot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/perfplot/default.nix b/pkgs/development/python-modules/perfplot/default.nix
index cf60da1cdb49..c5a2b89da71f 100644
--- a/pkgs/development/python-modules/perfplot/default.nix
+++ b/pkgs/development/python-modules/perfplot/default.nix
@@ -23,7 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-bu6eYQukhLE8sLkS3PbqTgXOqJFXJYXTcXAhmjaq48g=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
+
+  pythonRelaxBuildSystem = [ "flit-core" ];
 
   propagatedBuildInputs = [
     matplotlib
