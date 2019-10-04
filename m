From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.gaia: Enable for Python3
Date: Fri, 04 Oct 2019 11:39:13 +0000
Message-ID: <70389.patch.bad2662e07bd@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389/commits/bad2662e07bd477ef818819f74c5fc3d391390f1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf70810d752d..f61ca230c075 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2428,7 +2428,8 @@ in {
 
   fx2 = callPackage ../development/python-modules/fx2 { };
 
-  gaia = (toPythonModule (pkgs.gaia.override {
+  # gaia isn't supported with python3 and it's not available from pypi
+  gaia = disabledIf (isPyPy || isPy3k) (toPythonModule (pkgs.gaia.override {
     pythonPackages = self;
     pythonSupport = true;
   }));
