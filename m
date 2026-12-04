From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tabbyapi: 0-unstable-2026-11-01 -> 0-unstable-2026-12-25
Date: Fri, 04 Dec 2026 18:17:30 +0000
Message-ID: <597598.patch.306148e533cb@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/306148e533cb7df107f0163c3245a9dd5555065b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index f2641121b9df..d3e28a15e557 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "01f939c0ee10f10b5f5350047462effad01a4274";
-    hash = "sha256-Sgn7/WeLuby899gHpGNxnaTxsbYdq2yxpt3fNeLhpn8=";
+    rev = "e3fead4f08b309e40693da7ecf071ce48c17bbd4";
+    hash = "sha256-xEqY1/eOnW38fF2hABCNN+KIWUmQi1IQpZKHpweyP7s=";
   };
 
   build-system = with python3Packages; [
@@ -62,22 +62,22 @@ python3Packages.buildPythonApplication {
   '';
 
   optional-dependencies = with python3Packages; {
-    dev = [
-      ruff
-    ];
+    # dev = [
+    #   ruff
+    # ];
     extras = [
-      infinity-emb
+      # infinity-emb
       sentence-transformers
     ];
   };
 
   postInstall = ''
     cp *.py $out/${python3Packages.python.sitePackages}/
-    cp -r {common,endpoints,backends,templates} $out/${python3Packages.python.sitePackages}/
+    cp -r {common,endpoints,backends} $out/${python3Packages.python.sitePackages}/
 
     # They are wanted during runtime
     mkdir -p $out/share/tabbyapi
-    cp -r sampler_overrides $out/share/tabbyapi/
+    cp -r sampler_overrides templates $out/share/tabbyapi/
   '';
 
   postFixup = ''
