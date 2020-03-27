From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] phpPackages.exts: Make mkExtension pass on additional args to mkDerivation
Date: Fri, 27 Mar 2020 17:36:04 +0000
Message-ID: <83514.patch.88539195922e@nixpkgs.nixlore.dev>
In-Reply-To: <83514@nixpkgs.nixlore.dev>
References: <83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83514/commits/88539195922e1facb96d71f35f08703e3970582a
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index cc830fa34986..af86a2f10e15 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -712,8 +712,8 @@ let
       , buildInputs ? []
       , zendExtension ? false
       , ...
-    }: stdenv.mkDerivation {
-      pname = "php-ext-${name}";
+    }@args: stdenv.mkDerivation (args // {
+      pname = "php-${name}";
 
       inherit (php) version src;
       sourceRoot = "php-${php.version}/ext/${name}";
@@ -728,7 +728,7 @@ let
         mkdir -p $out/lib/php/extensions
         cp modules/${name}.so $out/lib/php/extensions/ext-${name}.so
       '';
-    };
+    });
 
     # This list contains build instructions for different modules that one may
     # want to build.
