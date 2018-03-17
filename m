From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] Revert incorrect naming.
Date: Sat, 17 Mar 2018 15:42:04 +0000
Message-ID: <37254.patch.55f320f06321@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/55f320f0632174678d084121eee6e8c21c5516fc
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index a781a2d2fca3..2d966af47ade 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -271,8 +271,9 @@ stdenv.mkDerivation ({
     for p in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
       ${optionalString doVerbose ''
         echo $p
-    ''}if [ -d "$p/lib/${ghc.targetPrefix}${ghc.name}/package.conf.d" ]; then
-        cp -f "$p/lib/${ghc.targetPrefix}${ghc.name}/package.conf.d/"*.conf $packageConfDir/
+        echo $p/lib/${ghc.name}/package.conf.d
+    ''}if [ -d "$p/lib/${ghc.name}/package.conf.d" ]; then
+        cp -f "$p/lib/${ghc.name}/package.conf.d/"*.conf $packageConfDir/
         continue
       fi
       if [ -d "$p/include" ]; then
