From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Make gaia unsupported with python2
Date: Fri, 04 Oct 2019 08:27:19 +0000
Message-ID: <70372.patch.a45c9f541c35@nixpkgs.nixlore.dev>
In-Reply-To: <70372@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372/commits/a45c9f541c35ae52ef72afdce41402e6096da87d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c9786fa45ba..534632ea1db3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2372,7 +2372,8 @@ in {
 
   fx2 = callPackage ../development/python-modules/fx2 { };
 
-  gaia = (toPythonModule (pkgs.gaia.override {
+  # gaia isn't supported with python3 and it's not available from pypi
+  gaia = disabledIf (isPyPy || isPy3k) (toPythonModule (pkgs.gaia.override {
     pythonPackages = self;
     pythonSupport = true;
   }));
