From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/44] more logging.
Date: Wed, 21 Nov 2018 06:56:05 +0000
Message-ID: <50869.patch.2276ff8ab36c@nixpkgs.nixlore.dev>
In-Reply-To: <50869@nixpkgs.nixlore.dev>
References: <50869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50869/commits/2276ff8ab36c6fcd445a8418d214e6bbefd7636d
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index d52a02b88d9d..a781a2d2fca3 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -269,8 +269,10 @@ stdenv.mkDerivation ({
 
     # host.*Pkgs defined in stdenv/setup.hs
     for p in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
-      if [ -d "$p/lib/${ghc.name}/package.conf.d" ]; then
-        cp -f "$p/lib/${ghc.name}/package.conf.d/"*.conf $packageConfDir/
+      ${optionalString doVerbose ''
+        echo $p
+    ''}if [ -d "$p/lib/${ghc.targetPrefix}${ghc.name}/package.conf.d" ]; then
+        cp -f "$p/lib/${ghc.targetPrefix}${ghc.name}/package.conf.d/"*.conf $packageConfDir/
         continue
       fi
       if [ -d "$p/include" ]; then
