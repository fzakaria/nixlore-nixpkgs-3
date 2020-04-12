From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] Replace _all_ occurences of %outname% in env's strings
Date: Sun, 12 Apr 2020 20:51:01 +0000
Message-ID: <85103.patch.74a01b38fc29@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/74a01b38fc290b67bb93cb9d26898cf6f4941ba1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix                | 34 ++++++++++++++++---
 pkgs/development/libraries/dconf/default.nix  |  2 +-
 .../libraries/gdk-pixbuf/default.nix          |  1 +
 .../development/libraries/librsvg/default.nix |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 9dd650e99120..6ef51a36190f 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -45,16 +45,40 @@ let
       pkg:
       (builtins.hasAttr "propagateEnv" pkg)
     ) allInputs;
+    # Given a package, it's outputs and an envStr such as found in the values
+    # of passthru's `propagateEnv`, it replaces all occurences of %<outname>%
+    # from envStr according to the pkg.outputs
+    replaceAllOutputs = {
+      pkg,
+      envStr,
+      outputs,
+      outname ? "out",
+    }:
+      let
+        outname = builtins.elemAt outputs 0;
+      in
+      if (builtins.length outputs) == 0 then
+        envStr
+      else
+        replaceAllOutputs {
+          inherit pkg;
+          outputs = lib.lists.subtractLists [outname] outputs;
+          envStr = builtins.replaceStrings
+            [ "%${outname}%" ]
+            [ "${pkg.${outname}}" ]
+          envStr;
+        }
+    ;
     envInfo = map (
       pkg:
       (lib.attrsets.mapAttrs (
         name:
         value:
-        # TODO: make this work with other outputs as well
-        builtins.replaceStrings
-        [ "%out%" ]
-        [ "${pkg.out}" ]
-        value
+        replaceAllOutputs {
+          inherit pkg;
+          outputs = pkg.outputs;
+          envStr = value;
+        }
       ) pkg.propagateEnv)
     ) envPkgs;
     # envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index cf462ae3fec9..6698ba0773cf 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GIO_EXTRA_MODULES = "%out%/lib/gio/modules";
+      GIO_EXTRA_MODULES = "%lib%/lib/gio/modules";
     };
   };
 
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index 95b39d1d2fd8..f69739296295 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -98,6 +98,7 @@ in stdenv.mkDerivation rec {
 
     # gdk_pixbuf_moduledir variable from gdk-pixbuf-2.0.pc
     moduleDir = "lib/gdk-pixbuf-2.0/2.10.0/loaders";
+    cacheFile = "lib/gdk-pixbuf-2.0/2.10.0/loaders.cache";
     propagateEnv = {
       GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
     };
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index a11a33a7cd87..dc4ef59117b5 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GDK_PIXBUF_MODULE_FILE = "%out%/${gdk-pixbuf.moduleDir}/loaders.cache";
+      GDK_PIXBUF_MODULE_FILE = "%out%/${gdk-pixbuf.cacheFile}";
       GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
     };
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 214a1a3eca03..91e835a1f593 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22282,7 +22282,7 @@ in
     extraPkgsByOverride = [
       dconf
       librsvg
-      pango
+      gdk-pixbuf
       atk
     ];
   };
