From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tabbyapi: 0-unstable-2026-11-01 -> 0-unstable-2026-12-20
Date: Fri, 04 Dec 2026 18:17:30 +0000
Message-ID: <597598.patch.d36a50657646@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/d36a50657646b727ef2b83442f828fd542effe30
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index f2641121b9df..b7034963b6e7 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "01f939c0ee10f10b5f5350047462effad01a4274";
-    hash = "sha256-Sgn7/WeLuby899gHpGNxnaTxsbYdq2yxpt3fNeLhpn8=";
+    rev = "d6c644d4db3b53fee10506fa2912d9f2629e9b77";
+    hash = "sha256-cDbjQibT0BHCGGbbE9zVbGTOwNIRaJXHfV9B3Qe8lM8=";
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
