From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.construct-classes: fix build
Date: Sat, 26 Dec 2026 20:01:57 +0000
Message-ID: <607741.patch.7b3ac4b932dd@nixpkgs.nixlore.dev>
In-Reply-To: <607741@nixpkgs.nixlore.dev>
References: <607741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607741/commits/7b3ac4b932dd9fd5686eb03b30f7d6dc90ef3fac
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/construct-classes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/construct-classes/default.nix b/pkgs/development/python-modules/construct-classes/default.nix
index 2f7bab65abb9..0e87561ae0a1 100644
--- a/pkgs/development/python-modules/construct-classes/default.nix
+++ b/pkgs/development/python-modules/construct-classes/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [ construct ];
 
   nativeCheckInputs = [ pytestCheckHook ];
