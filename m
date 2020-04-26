From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 26 Apr 2020 17:10:01 +0000
Message-ID: <85026.c619587240@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-619587240
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this simple changes worked extensions:
```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 9b751672fbb..736549abd16 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -17,18 +17,18 @@ let
     , defaultPhpExtensions

     # Sapi flags
-    , cgiSupport ? true
+    , cgiSupport ? false
     , cliSupport ? true
-    , fpmSupport ? true
+    , fpmSupport ? false
     , pearSupport ? true
     , pharSupport ? true
     , phpdbgSupport ? true

     # Misc flags
-    , apxs2Support ? !stdenv.isDarwin
+    , apxs2Support ? false
     , argon2Support ? true
     , cgotoSupport ? false
-    , embedSupport ? false
+    , embedSupport ? true
     , ipv6Support ? true
     , systemdSupport ? stdenv.isLinux
     , valgrindSupport ? true
@@ -302,6 +302,10 @@ let
   php73 = php73base.withExtensions defaultPhpExtensionsWithHash;
   php72 = php72base.withExtensions defaultPhpExtensionsWithHash;

+  php74-unit = php74base.withExtensions defaultPhpExtensions;
+  php73-unit = php73base.withExtensions defaultPhpExtensionsWithHash;
+  php72-unit = php72base.withExtensions defaultPhpExtensionsWithHash;
+
 in {
-  inherit php72base php73base php74base php72 php73 php74;
+  inherit php72base php73base php74base php72 php73 php74 php72-unit php73-unit php74-unit;
 }
diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
index f8992bf166b..40873ad991e 100644
--- a/pkgs/servers/http/unit/default.nix
+++ b/pkgs/servers/http/unit/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchFromGitHub, which
 , withPython2 ? false, python2
 , withPython3 ? true, python3, ncurses
-, withPHP72 ? false, php72base
-, withPHP73 ? true, php73base
+, withPHP72 ? false, php72-unit, php72base
+, withPHP73 ? true, php73-unit, php73base
 , withPerl528 ? false, perl528
 , withPerl530 ? true, perl530
 , withPerldevel ? false, perldevel
@@ -16,19 +16,7 @@

 with stdenv.lib;

-let
-  phpConfig = {
-    embedSupport = true;
-    apxs2Support = false;
-    systemdSupport = false;
-    phpdbgSupport = false;
-    cgiSupport = false;
-    fpmSupport = false;
-  };
-
-  php72-unit = php72base.override phpConfig;
-  php73-unit = php73base.override phpConfig;
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   version = "1.16.0";
   pname = "unit";

@@ -71,8 +59,8 @@ in stdenv.mkDerivation rec {
   postConfigure = ''
     ${optionalString withPython2    "./configure python --module=python2  --config=${python2}/bin/python2-config  --lib-path=${python2}/lib"}
     ${optionalString withPython3    "./configure python --module=python3  --config=${python3}/bin/python3-config  --lib-path=${python3}/lib"}
-    ${optionalString withPHP72      "./configure php    --module=php72    --config=${php72-unit.dev}/bin/php-config    --lib-path=${php72-unit}/lib"}
-    ${optionalString withPHP73      "./configure php    --module=php73    --config=${php73-unit.dev}/bin/php-config    --lib-path=${php73-unit}/lib"}
+    ${optionalString withPHP72      "./configure php    --module=php72    --config=${php72base.dev}/bin/php-config    --lib-path=${php72-unit}/lib"}
+    ${optionalString withPHP73      "./configure php    --module=php73    --config=${php73base.dev}/bin/php-config    --lib-path=${php73-unit}/lib"}
     ${optionalString withPerl528    "./configure perl   --module=perl528  --perl=${perl528}/bin/perl"}
     ${optionalString withPerl530    "./configure perl   --module=perl530  --perl=${perl530}/bin/perl"}
     ${optionalString withPerldevel  "./configure perl   --module=perldev  --perl=${perldevel}/bin/perl"}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e358c76598d..b5aee14f40a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -362,25 +362,6 @@ mapAliases ({
       fpmSupport = false;
     }
   ''; # added 2020-04-01
-  php72-unit = php-unit; # added 2020-04-01
-  php73-unit = php-unit; # added 2020-04-01
-  php74-unit = php-unit; # added 2020-04-01
-
-  phpPackages-unit = throw ''
-    php*Packages-unit has been dropped, you can build something
-     similar with this following snippet:
-    (php74.override {
-      embedSupport = true;
-      apxs2Support = false;
-      systemdSupport = false;
-      phpdbgSupport = false;
-      cgiSupport = false;
-      fpmSupport = false;
-    }).packages
-  ''; # added 2020-04-01
-  php74Packages-unit = phpPackages-unit;
-  php73Packages-unit = phpPackages-unit;
-  php72Packages-unit = phpPackages-unit;

   pidgin-with-plugins = pidgin; # added 2016-06
   pidginlatex = pidgin-latex; # added 2018-01-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ce001a053f..e6f5b8a6f92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9494,9 +9494,14 @@ in
   php73Extensions = recurseIntoAttrs php73.extensions;
   php74Extensions = recurseIntoAttrs php74.extensions;

+  phpUnitExtensions = php74UnitExtensions;
+  php72UnitExtensions = recurseIntoAttrs php72-unit.extensions;
+  php73UnitExtensions = recurseIntoAttrs php73-unit.extensions;
+  php74UnitExtensions = recurseIntoAttrs php74-unit.extensions;
+
   inherit (callPackage ../development/interpreters/php {
     stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
-  }) php74 php73 php72 php74base php73base php72base;
+  }) php74 php73 php72 php74base php73base php72base php72-unit php73-unit php74-unit;

   picoc = callPackage ../development/interpreters/picoc {};

```
