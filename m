From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: Allow the use to pass extraBuildMk to append to mk/build.mk
Date: Thu, 13 Dec 2018 05:06:01 +0000
Message-ID: <51927.patch.d6adc2bf0ab0@nixpkgs.nixlore.dev>
In-Reply-To: <51927@nixpkgs.nixlore.dev>
References: <51927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51927/commits/d6adc2bf0ab05b8b8c23b81c1061a2804864bd04
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be no sane way currently to add custom stuff to
mk/build.mk short of copying out the GHC expression and changing it
through there.
---
 pkgs/development/compilers/ghc/8.2.2.nix | 5 ++++-
 pkgs/development/compilers/ghc/8.4.4.nix | 5 ++++-
 pkgs/development/compilers/ghc/8.6.1.nix | 5 ++++-
 pkgs/development/compilers/ghc/8.6.2.nix | 5 ++++-
 pkgs/development/compilers/ghc/8.6.3.nix | 5 ++++-
 pkgs/development/compilers/ghc/head.nix  | 5 ++++-
 6 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index 3ecea2b54edb..2fa203c548e3 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -31,6 +31,9 @@
   # deterministic profiling symbol names, at the cost of a slightly
   # non-standard GHC API
   deterministicProfiling ? false
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -63,7 +66,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: [ ncurses ]
diff --git a/pkgs/development/compilers/ghc/8.4.4.nix b/pkgs/development/compilers/ghc/8.4.4.nix
index 1ea18149d1ef..e8c4bb1414cc 100644
--- a/pkgs/development/compilers/ghc/8.4.4.nix
+++ b/pkgs/development/compilers/ghc/8.4.4.nix
@@ -33,6 +33,9 @@
   # deterministic profiling symbol names, at the cost of a slightly
   # non-standard GHC API
   deterministicProfiling ? false
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -65,7 +68,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 434570fe9889..f9c950714839 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -29,6 +29,9 @@
 , # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "perf-cross"
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -61,7 +64,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
diff --git a/pkgs/development/compilers/ghc/8.6.2.nix b/pkgs/development/compilers/ghc/8.6.2.nix
index 85853e158327..fb914a0dbee7 100644
--- a/pkgs/development/compilers/ghc/8.6.2.nix
+++ b/pkgs/development/compilers/ghc/8.6.2.nix
@@ -29,6 +29,9 @@
 , # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "perf-cross"
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -61,7 +64,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
diff --git a/pkgs/development/compilers/ghc/8.6.3.nix b/pkgs/development/compilers/ghc/8.6.3.nix
index b29b7facd1f4..067a263df349 100644
--- a/pkgs/development/compilers/ghc/8.6.3.nix
+++ b/pkgs/development/compilers/ghc/8.6.3.nix
@@ -29,6 +29,9 @@
 , # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "perf-cross"
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -61,7 +64,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 29de668767b8..882ecb2ff8bb 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -30,6 +30,9 @@
 , # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "perf-cross"
+
+, # Anything to add to build.mk.
+  extraBuildMk ? ""
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -62,7 +65,7 @@ let
     GhcRtsHcOpts += -fPIC
   '' + stdenv.lib.optionalString targetPlatform.useAndroidPrebuilt ''
     EXTRA_CC_OPTS += -std=gnu99
-  '';
+  '' + extraBuildMk;
 
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
