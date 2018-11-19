From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] all-packages: remove some functions
Date: Mon, 19 Nov 2018 20:08:05 +0000
Message-ID: <50776.patch.2992c50d9378@nixpkgs.nixlore.dev>
In-Reply-To: <50776@nixpkgs.nixlore.dev>
References: <50776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776/commits/2992c50d93787e4383c24cebef9407928c290e86
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b4730f35184..bb9c48ef09fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -367,7 +367,7 @@ with pkgs;
 
   singularity-tools = callPackage ../build-support/singularity-tools { };
 
-  srcOnly = args: callPackage ../build-support/src-only args;
+  srcOnly = callPackage ../build-support/src-only;
 
   substituteAll = callPackage ../build-support/substitute/substitute-all.nix { };
 
@@ -401,9 +401,6 @@ with pkgs;
     { deps = [ pkgs.lcov pkgs.enableGCOVInstrumentation ]; }
     ../build-support/setup-hooks/make-coverage-analysis-report.sh;
 
-  # intended to be used like nix-build -E 'with import <nixpkgs> {}; enableDebugging fooPackage'
-  enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
-
   findXMLCatalogs = makeSetupHook { } ../build-support/setup-hooks/find-xml-catalogs.sh;
 
   wrapGAppsHook = makeSetupHook {
@@ -15609,8 +15606,6 @@ with pkgs;
     gtk = self.gtk2;
   };
 
-  themes = name: callPackage (../data/misc/themes + ("/" + name + ".nix")) {};
-
   theano = callPackage ../data/fonts/theano { };
 
   template-glib = callPackage ../development/libraries/template-glib { };
