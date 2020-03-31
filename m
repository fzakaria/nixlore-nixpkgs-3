From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] php: Make mkExtension pass on additional args to mkDerivation
Date: Tue, 31 Mar 2020 20:31:56 +0000
Message-ID: <83896.patch.14bfb844d629@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896/commits/14bfb844d6293dbf9eedbbc7707347f1c407bb51
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 7d690c0ec51a..198b2c2e8e97 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -716,7 +716,7 @@ let
       , zendExtension ? false
       , doCheck ? true
       , ...
-    }: stdenv.mkDerivation {
+    }@args: stdenv.mkDerivation ((builtins.removeAttrs args [ "name" ]) // {
       pname = "php-${name}";
 
       inherit (php) version src;
@@ -748,7 +748,7 @@ let
         mkdir -p $out/lib/php/extensions
         cp modules/${name}.so $out/lib/php/extensions/${name}.so
       '';
-    };
+    });
 
     # This list contains build instructions for different modules that one may
     # want to build.
