From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.formbox: relax flit-core build-system
Date: Thu, 05 Nov 2026 21:30:37 +0000
Message-ID: <583792.patch.095992e13f42@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/095992e13f4261910b5267618adc4a5aa0516a7e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formbox/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/formbox/default.nix b/pkgs/development/python-modules/formbox/default.nix
index 33456c71fa86..548a79d0bc72 100644
--- a/pkgs/development/python-modules/formbox/default.nix
+++ b/pkgs/development/python-modules/formbox/default.nix
@@ -18,7 +18,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ flit-core ];
-  propagatedBuildInputs = [
+
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
+  dependencies = [
     mistune
     nh3
   ];
