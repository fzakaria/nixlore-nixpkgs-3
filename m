From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 12:47:50 +0000
Message-ID: <36903.c372653385@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372653385
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness sake here is my collection of hacks:

For qt related failures (only applied to latest qt version, didn't bother with others):

```diff
diff --git a/pkgs/development/libraries/qt-5/5.10/default.nix b/pkgs/development/libraries/qt-5/5.10/default.nix
index eeff3456833..c03cc70706c 100644
--- a/pkgs/development/libraries/qt-5/5.10/default.nix
+++ b/pkgs/development/libraries/qt-5/5.10/default.nix
@@ -25,6 +25,8 @@ top-level attribute to `top-level/all-packages.nix`.
   developerBuild ? false,
   decryptSslTraffic ? false,
   debug ? false,
+  substituteAll,
+  bash
 }:

 with stdenv.lib;
@@ -37,7 +39,10 @@ let
   srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; };

   patches = {
-    qtbase = [ ./qtbase.patch ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;
+    qtbase = [ (substituteAll {
+        inherit bash;
+        src = ./qtbase.patch;
+    }) ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
diff --git a/pkgs/development/libraries/qt-5/5.10/qtbase.patch b/pkgs/development/libraries/qt-5/5.10/qtbase.patch
index 286dea2178b..e4bf045dd8f 100644
--- a/pkgs/development/libraries/qt-5/5.10/qtbase.patch
+++ b/pkgs/development/libraries/qt-5/5.10/qtbase.patch
@@ -730,7 +730,7 @@ index 1903e509c8..ae7b585989 100644
      cmd = $$eval(QT_TOOL.$${2}.binary)
      isEmpty(cmd) {
 -        cmd = $$[QT_HOST_BINS]/$$2
-+        cmd = $$system("command -v $$2")
++        cmd = $$system("@bash@/bin/bash -c \"command -v $$2\"")
          exists($${cmd}.pl) {
              $${1}_EXE = $${cmd}.pl
              cmd = perl -w $$system_path($${cmd}.pl)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98001c416fa..1ce56364ef9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10962,7 +10962,7 @@ with pkgs;
   qt510 = recurseIntoAttrs (makeOverridable
     (import ../development/libraries/qt-5/5.10) {
       inherit newScope;
-      inherit stdenv fetchurl makeSetupHook makeWrapper;
+      inherit stdenv fetchurl makeSetupHook makeWrapper substituteAll bash;
       bison = bison2; # error: too few arguments to function 'int yylex(...
       inherit cups;
       harfbuzz = harfbuzz-icu;
```

For building nixStable2 on NixOS 17.09 with more feature-full sandbox shell:


```
let shell = pkgs.busybox.override {
  useMusl = true;
  enableStatic = true;
  enableMinimal = true;
  extraConfig = ''
    CONFIG_FEATURE_FANCY_ECHO y
    CONFIG_FEATURE_SH_MATH y
    CONFIG_FEATURE_SH_MATH_64 y

    CONFIG_ASH y
    CONFIG_ASH_OPTIMIZE_FOR_SIZE y

    CONFIG_ASH_ALIAS y
    CONFIG_ASH_BASH_COMPAT y
    CONFIG_ASH_CMDCMD y
    CONFIG_ASH_ECHO y
    CONFIG_ASH_GETOPTS y
    CONFIG_ASH_INTERNAL_GLOB y
    CONFIG_ASH_JOB_CONTROL y
    CONFIG_ASH_PRINTF y
    CONFIG_ASH_TEST y
  '';
  };
  nix = pkgs.nixStable2.overrideAttrs(old: {
  configureFlags = (pkgs.lib.filter
    (flag: pkgs.lib.hasPrefix "--with-sandbox-shell" flag != true)
    (old.configureFlags or []))
    ++ [ "--with-sandbox-shell=${shell}/bin/busybox" ];
  });
in {
...
  nix.package = nix;
...
}
```

To be able to build that Nix package the system needs to be first switched back to 1.11.16 before the rebuild as again nixStable2 can't build busybox.

It's really just me brute-forcing my way to a solution so they are probably not proper fixes.
