From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] php: Drop phpbase packages since they aren't needed anymore
Date: Tue, 17 Mar 2020 17:20:43 +0000
Message-ID: <82794.patch.26eee55ec552@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/26eee55ec552f2992f32ac52e3c81871e014c43b
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/php.section.md       | 19 ++++++-------------
 pkgs/development/interpreters/php/default.nix |  2 --
 pkgs/top-level/all-packages.nix               |  9 ++++-----
 3 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
index c5c739d2b08b..f6f71fea5e85 100644
--- a/doc/languages-frameworks/php.section.md
+++ b/doc/languages-frameworks/php.section.md
@@ -14,9 +14,6 @@ sufficient testing in nixpkgs. This may not be the latest and we tend to upgrade
 to the latest after branch-off for a new NixOS release so we get more testing
 before the next release.
 
-We also have an attribute called `phpbase` that contains a smaller set of default
-extensions but can be extended to your liking.
-
 We keep releases as long as they are supported for the entirety of the next
 NixOS release life cycle. See [PHP Supported Versions](https://www.php.net/supported-versions.php).
 
@@ -35,11 +32,7 @@ attribute is a mix of sources (such as `pecl` and other places).
 The different versions of PHP that nixpkgs fetch is located under attributes
 named based on major and minor version number (example: `php74` is PHP 7.4).
 
-The same pattern with the versioning applies to the packages attribute set and
-to the base attributes.
-
-The packages attribute set for PHP 7.4 is named `php74Packages` and the attribute
-for PHP 7.4 base package is named `php74base`.
+The packages attribute set for PHP 7.4 is named `php74Packages`.
 
 #### Installing PHP with packages
 
@@ -48,9 +41,9 @@ There's two different kinds of things you could install:
    automatically comes with the necessary PHP environment, certain extensions
    and libraries around it.
  - A PHP interpreter with certain extensions available.
-   The `phpbase` attribute provides `phpbase.buildEnv` that allows you to wrap
-   the PHP derivation with an additional config file that makes PHP import
-   additional libraries or dependencies.
+   The `php` attribute provides `php.buildEnv` that allows you to wrap the PHP
+   derivation with an additional config file that makes PHP import another set
+   of extensions instead of the default provided selection.
 
 ##### Example setup for `phpfpm`
 
@@ -59,7 +52,7 @@ the "foo" `phpfpm` pool:
 
 ```nix
 let
-  myPhp = phpbase.buildEnv { exts = pp: with pp; [ imagick exts.opcache ]; };
+  myPhp = php.buildEnv { exts = pp: with pp; [ imagick exts.opcache ]; };
 in {
   services.phpfpm.pools."foo".phpPackage = myPhp;
 };
@@ -71,5 +64,5 @@ This brings up a temporary environment that contains a PHP interpreter with
 `imagick` and `opcache` enabled.
 
 ```sh
-nix-shell -p 'phpbase.buildEnv { exts = pp: with pp; [ imagick exts.opcache ]; }'
+nix-shell -p 'php.buildEnv { exts = pp: with pp; [ imagick exts.opcache ]; }'
 ```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 51aecd9e4d50..fdcfe8668265 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -224,8 +224,6 @@ let
     ] ++ lib.optionals (!stdenv.isDarwin) [ imap ]);
   };
 in {
-  inherit php72base php73base php74base;
-
   php74 = php74base.buildEnv defaultPhpExtensions;
   php73 = php73base.buildEnv defaultPhpExtensions;
   php72 = php72base.buildEnv defaultPhpExtensions;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d64e239a1969..546e8eea11b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9351,24 +9351,23 @@ in
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
 
   php = php74;
-  phpbase = php74base;
   phpPackages = php74Packages;
 
   php72Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
-    php = php72base;
+    php = php72;
   });
 
   php73Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
-    php = php73base;
+    php = php73;
   });
 
   php74Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
-    php = php74base;
+    php = php74;
   });
 
   inherit (callPackages ../development/interpreters/php {
     stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
-  }) php74 php73 php72 php74base php73base php72base;
+  }) php74 php73 php72;
 
   picoc = callPackage ../development/interpreters/picoc {};
 
