From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] php: Make mkExtension pass on additional args to mkDerivation
Date: Tue, 17 Mar 2020 17:20:51 +0000
Message-ID: <82794.patch.e50e9c9a9e68@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/e50e9c9a9e68a1e6f65efb7d85480ef2a0ebf2af
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index bf83059747b8..a988c3b64880 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -716,7 +716,7 @@ let
       , zendExtension ? false
       , doCheck ? true
       , ...
-    }: stdenv.mkDerivation {
+    }@args: stdenv.mkDerivation (args // {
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
