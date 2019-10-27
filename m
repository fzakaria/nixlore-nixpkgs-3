From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phpPackages.composer2nix: init at 0.0.3
Date: Sun, 27 Oct 2019 08:31:08 +0000
Message-ID: <72066.patch.f5af2e412eb5@nixpkgs.nixlore.dev>
In-Reply-To: <72066@nixpkgs.nixlore.dev>
References: <72066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72066/commits/f5af2e412eb5704e826c6f7e617b0d9990aff5e2
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/composer2nix/composer.json   |   5 +
 .../php-packages/composer2nix/composer.lock   | 101 ++++++++++++++++++
 .../php-packages/composer2nix/default.nix     |  32 ++++++
 .../composer2nix/php-packages.nix             |  29 +++++
 pkgs/top-level/php-packages.nix               |   4 +
 5 files changed, 171 insertions(+)
 create mode 100644 pkgs/development/php-packages/composer2nix/composer.json
 create mode 100644 pkgs/development/php-packages/composer2nix/composer.lock
 create mode 100644 pkgs/development/php-packages/composer2nix/default.nix
 create mode 100644 pkgs/development/php-packages/composer2nix/php-packages.nix

diff --git a/pkgs/development/php-packages/composer2nix/composer.json b/pkgs/development/php-packages/composer2nix/composer.json
new file mode 100644
index 000000000000..de83528bddad
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/composer.json
@@ -0,0 +1,5 @@
+{
+    "require": {
+        "svanderburg/composer2nix": "^0.0.3"
+    }
+}
diff --git a/pkgs/development/php-packages/composer2nix/composer.lock b/pkgs/development/php-packages/composer2nix/composer.lock
new file mode 100644
index 000000000000..6fdc1a653711
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/composer.lock
@@ -0,0 +1,101 @@
+{
+    "_readme": [
+        "This file locks the dependencies of your project to a known state",
+        "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
+        "This file is @generated automatically"
+    ],
+    "content-hash": "315900437a8d78024a4c5f4e80e2ce0a",
+    "packages": [
+        {
+            "name": "svanderburg/composer2nix",
+            "version": "v0.0.3",
+            "source": {
+                "type": "git",
+                "url": "https://github.com/svanderburg/composer2nix.git",
+                "reference": "2fb157acaf0ecbe34436195c694637396f7258a6"
+            },
+            "dist": {
+                "type": "zip",
+                "url": "https://api.github.com/repos/svanderburg/composer2nix/zipball/2fb157acaf0ecbe34436195c694637396f7258a6",
+                "reference": "2fb157acaf0ecbe34436195c694637396f7258a6",
+                "shasum": ""
+            },
+            "require": {
+                "svanderburg/pndp": "0.0.2"
+            },
+            "require-dev": {
+                "phpdocumentor/phpdocumentor": "2.9.x"
+            },
+            "bin": [
+                "bin/composer2nix"
+            ],
+            "type": "library",
+            "autoload": {
+                "psr-4": {
+                    "Composer2Nix\\": "src/Composer2Nix"
+                }
+            },
+            "notification-url": "https://packagist.org/downloads/",
+            "license": [
+                "MIT"
+            ],
+            "authors": [
+                {
+                    "name": "Sander van der Burg",
+                    "email": "svanderburg@gmail.com",
+                    "homepage": "http://sandervanderburg.nl"
+                }
+            ],
+            "description": "Generate Nix expressions to build PHP composer packages",
+            "time": "2018-06-29T20:58:30+00:00"
+        },
+        {
+            "name": "svanderburg/pndp",
+            "version": "v0.0.2",
+            "source": {
+                "type": "git",
+                "url": "https://github.com/svanderburg/pndp.git",
+                "reference": "4bfe9c4120c23354ab8dc295957dc3009a39bff0"
+            },
+            "dist": {
+                "type": "zip",
+                "url": "https://api.github.com/repos/svanderburg/pndp/zipball/4bfe9c4120c23354ab8dc295957dc3009a39bff0",
+                "reference": "4bfe9c4120c23354ab8dc295957dc3009a39bff0",
+                "shasum": ""
+            },
+            "require-dev": {
+                "phpdocumentor/phpdocumentor": "2.9.x"
+            },
+            "bin": [
+                "bin/pndp-build"
+            ],
+            "type": "library",
+            "autoload": {
+                "psr-4": {
+                    "PNDP\\": "src/PNDP"
+                }
+            },
+            "notification-url": "https://packagist.org/downloads/",
+            "license": [
+                "MIT"
+            ],
+            "authors": [
+                {
+                    "name": "Sander van der Burg",
+                    "email": "svanderburg@gmail.com",
+                    "homepage": "http://sandervanderburg.nl"
+                }
+            ],
+            "description": "PNDP: An internal DSL for Nix in PHP",
+            "time": "2017-10-22T12:43:22+00:00"
+        }
+    ],
+    "packages-dev": [],
+    "aliases": [],
+    "minimum-stability": "stable",
+    "stability-flags": [],
+    "prefer-stable": false,
+    "prefer-lowest": false,
+    "platform": [],
+    "platform-dev": []
+}
diff --git a/pkgs/development/php-packages/composer2nix/default.nix b/pkgs/development/php-packages/composer2nix/default.nix
new file mode 100644
index 000000000000..8a231d8c7696
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/default.nix
@@ -0,0 +1,32 @@
+{ pkgs, buildComposerEnv, php, noDev ? true }:
+
+let
+  composer2nixPkg = import ./php-packages.nix {
+    composerEnv = buildComposerEnv;
+    inherit (pkgs) fetchurl fetchgit fetchhg fetchsvn;
+  };
+in buildComposerEnv.buildPackage rec {
+  inherit noDev;
+  inherit (composer2nixPkg) packages devPackages;
+
+  pname = "composer2nix";
+  version = "0.0.3";
+
+  src = ./.;
+
+  executable = true;
+  symlinkDependencies = false;
+
+  # Patch the php file to look for the autoload in the expected place
+  postInstall = ''
+    substituteInPlace $out/bin/composer2nix \
+      --replace 'dirname(__FILE__)."/../vendor/autoload.php"' \"$out/share/php/composer2nix-${version}/vendor/autoload.php\"
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Generate nix expressions to build PHP packages";
+    license = licenses.mit;
+    homepage = "https://github.com/svanderburg/composer2nix";
+    maintainers = with maintainers; [ etu ];
+  };
+}
diff --git a/pkgs/development/php-packages/composer2nix/php-packages.nix b/pkgs/development/php-packages/composer2nix/php-packages.nix
new file mode 100644
index 000000000000..47b2340aa092
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/php-packages.nix
@@ -0,0 +1,29 @@
+{ composerEnv, fetchurl, fetchgit ? null, fetchhg ? null, fetchsvn ? null }:
+
+let
+  packages = {
+    "svanderburg/composer2nix" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "svanderburg-composer2nix-2fb157acaf0ecbe34436195c694637396f7258a6";
+        src = fetchurl {
+          url = https://api.github.com/repos/svanderburg/composer2nix/zipball/2fb157acaf0ecbe34436195c694637396f7258a6;
+          sha256 = "01i3kxgx7pcmxafclp8ib08nib1xh6nvr5sbl6y38rw19xhnwa0m";
+        };
+      };
+    };
+    "svanderburg/pndp" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "svanderburg-pndp-4bfe9c4120c23354ab8dc295957dc3009a39bff0";
+        src = fetchurl {
+          url = https://api.github.com/repos/svanderburg/pndp/zipball/4bfe9c4120c23354ab8dc295957dc3009a39bff0;
+          sha256 = "0n2vwpwshv16bhb7a6j95m664zh4lpfa7dqmcyhmn89nxpgvg91y";
+        };
+      };
+    };
+  };
+  devPackages = {};
+in {
+  inherit packages devPackages;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index db9e2fe55c76..e014412abeb2 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -106,6 +106,10 @@ let
     };
   };
 
+  composer2nix = pkgs.callPackage ../development/php-packages/composer2nix {
+    inherit php buildComposerEnv;
+  };
+
   couchbase = buildPecl rec {
     version = "2.6.1";
     pname = "couchbase";
