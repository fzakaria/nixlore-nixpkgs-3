From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overrideDerivation: alternate fix
Date: Tue, 18 Aug 2015 00:22:59 +0000
Message-ID: <9312.patch.b4167e51a93d@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312/commits/b4167e51a93dc9a756f1bc54dac9e72fee2d375f
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modifies stdenv.mkDerivation to use makeOverridable, and modifies makeOverridable to allow chaining and access to the inner overrides, via overrideDerivation and overrideInner.

For compatibility with the old overrideDerivation, lib.overrideDerivation is changed to drill down to the last override and pass in some empty arrays.

Some packages use map mkDerivation; they need recent changes in Nix master to work.
---
 lib/customisation.nix                         | 33 +++++++------------
 .../cluster/panamax/api/default.nix           |  2 +-
 .../networking/cluster/panamax/ui/default.nix |  2 +-
 pkgs/build-support/fetchzip/default.nix       |  2 +-
 .../interpreters/ruby/bundler-env/default.nix |  2 +-
 pkgs/stdenv/generic/default.nix               |  4 +--
 6 files changed, 17 insertions(+), 28 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 585495469b24..f183dcd90927 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -34,21 +34,13 @@ rec {
      virtual machine.
   */
   overrideDerivation = drv: f:
-    let
-      newDrv = derivation (drv.drvAttrs // (f drv));
-    in addPassthru newDrv (
-      { meta = drv.meta or {};
-        passthru = if drv ? passthru then drv.passthru else {};
-      }
-      //
-      (drv.passthru or {})
-      //
-      (if (drv ? crossDrv && drv ? nativeDrv)
-       then {
-         crossDrv = overrideDerivation drv.crossDrv f;
-         nativeDrv = overrideDerivation drv.nativeDrv f;
-       }
-       else { }));
+    if drv ? overrideInner then overrideDerivation (drv.overrideInner) f else
+    (drv.overrideDerivation or drv.override) (x: f (x // {
+        buildInputs = x.buildInputs or [];
+        nativeBuildInputs = x.nativeBuildInputs or [];
+        propagatedBuildInputs = x.propagatedBuildInputs or [];
+        propagatedNativeBuildInputs = x.propagatedNativeBuildInputs or [];
+      }));
 
 
   makeOverridable = f: origArgs:
@@ -57,10 +49,9 @@ rec {
       overrideWith = newArgs: origArgs // (if builtins.isFunction newArgs then newArgs origArgs else newArgs);
     in
       if builtins.isAttrs ff then (ff //
-        { override = newArgs: makeOverridable f (overrideWith newArgs);
-          overrideDerivation = fdrv:
-            makeOverridable (args: overrideDerivation (f args) fdrv) origArgs;
-        })
+        { override = newArgs: makeOverridable f (overrideWith newArgs); }
+          // lib.optionalAttrs (ff ? override) { overrideDerivation = ff.override; }
+          // lib.optionalAttrs (ff ? overrideDerivation) { overrideInner = ff; } )
       else if builtins.isFunction ff then
         { override = newArgs: makeOverridable f (overrideWith newArgs);
           __functor = self: ff;
@@ -106,9 +97,7 @@ rec {
       auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
       finalArgs = auto // args;
       pkgs = f finalArgs;
-      mkAttrOverridable = name: pkg: pkg // {
-        override = newArgs: mkAttrOverridable name (f (finalArgs // newArgs)).${name};
-      };
+      mkAttrOverridable = name: pkg: makeOverridable (a: (f a).${name}) finalArgs;
     in lib.mapAttrs mkAttrOverridable pkgs;
 
 
diff --git a/pkgs/applications/networking/cluster/panamax/api/default.nix b/pkgs/applications/networking/cluster/panamax/api/default.nix
index dcfef83f1bec..5b9aef4563a2 100644
--- a/pkgs/applications/networking/cluster/panamax/api/default.nix
+++ b/pkgs/applications/networking/cluster/panamax/api/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     lockfile = ./Gemfile.lock;
     buildInputs = [ openssl ];
   };
-  bundler = bundler_HEAD.override { inherit ruby; };
+  bundler = bundler_HEAD.overrideDerivation { inherit ruby; };
 
   database_yml = builtins.toFile "database.yml" ''
     production:
diff --git a/pkgs/applications/networking/cluster/panamax/ui/default.nix b/pkgs/applications/networking/cluster/panamax/ui/default.nix
index 3dac10613625..6b1b7ca872f0 100644
--- a/pkgs/applications/networking/cluster/panamax/ui/default.nix
+++ b/pkgs/applications/networking/cluster/panamax/ui/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     buildInputs = [ openssl ];
   };
 
-  bundler = bundler_HEAD.override { inherit ruby; };
+  bundler = bundler_HEAD.overrideDerivation { inherit ruby; };
 
   src = fetchgit {
     rev = "refs/tags/v${version}";
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 46e7d917160c..1f003e3a6ac6 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -50,4 +50,4 @@ lib.overrideDerivation (fetchurl ({
     '');
 } // removeAttrs args [ "stripRoot" ]))
 # Hackety-hack: we actually need unzip hooks, too
-(x: {nativeBuildInputs = x.nativeBuildInputs++ [unzip];})
+(x: {buildInputs = x.buildInputs++ [unzip];})
diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index b51a6d49bd3d..3809ee4ec95b 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -18,7 +18,7 @@ let
 
   shellEscape = x: "'${lib.replaceChars ["'"] [("'\\'" + "'")] x}'";
   const = x: y: x;
-  bundler = bundler_HEAD.override { inherit ruby; };
+  bundler = bundler_HEAD.overrideDerivation { inherit ruby; };
   inherit (builtins) attrValues;
 
   gemName = attrs: "${attrs.name}-${attrs.version}.gem";
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 246ca3696d58..cce9540b3241 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -87,7 +87,7 @@ let
 
   # Add a utility function to produce derivations that use this
   # stdenv and its shell.
-  mkDerivation =
+  mkDerivation_ =
     { buildInputs ? []
     , nativeBuildInputs ? []
     , propagatedBuildInputs ? []
@@ -273,7 +273,7 @@ let
       # Whether we should run paxctl to pax-mark binaries.
       needsPax = isLinux;
 
-      inherit mkDerivation;
+      mkDerivation = lib.makeOverridable mkDerivation_;
 
       # For convenience, bring in the library functions in lib/ so
       # packages don't have to do that themselves.
