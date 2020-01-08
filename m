From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rxvt-unicode: support self-depending plugins in wrapper
Date: Wed, 08 Jan 2020 22:49:22 +0000
Message-ID: <77347.patch.dcfff7cf0989@nixpkgs.nixlore.dev>
In-Reply-To: <77347@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347/commits/dcfff7cf0989596123060c0c586394405ff21b94
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/rxvt-unicode/wrapper.nix             | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/rxvt-unicode/wrapper.nix b/pkgs/applications/misc/rxvt-unicode/wrapper.nix
index 8a833f234094..b791e8aae2ee 100644
--- a/pkgs/applications/misc/rxvt-unicode/wrapper.nix
+++ b/pkgs/applications/misc/rxvt-unicode/wrapper.nix
@@ -4,24 +4,35 @@
 , lib
 , rxvt-unicode-unwrapped
 , perlPackages
+, configure ? { availablePlugins, ... }:
+  { plugins = builtins.attrValues availablePlugins;
+    extraDeps = [ ];
+    perlDeps = [ ];
+  }
 }:
 
 let
   availablePlugins = import ../rxvt-unicode-plugins { inherit callPackage; };
 
-  wrapper =
-    { configure ? { availablePlugins, ... }:
-      { plugins = builtins.attrValues availablePlugins;
-        extraDeps = [ ];
-        perlDeps = [ ];
-      }
-    }:
-
+  # Transform the string "self" to the plugin itself.
+  # It's needed for plugins like bidi who depends on the perl
+  # package the provide themself.
+  mkPerlDeps = p:
+    let deps = p.perlPackages or [ ];
+    in map (x: if x == "self" then p else x) deps;
+
+  # The wrapper is called with a `configure` function
+  # that takes the urxvt plugins as input and produce
+  # the configuration of the wrapper: list of plugins,
+  # extra dependencies and perl dependencies.
+  # This provides simple way to customize urxvt using
+  # the `.override` mechanism.
+  wrapper = { configure, ... }:
     let 
       config = configure { inherit availablePlugins; };
       plugins = config.plugins or (builtins.attrValues availablePlugins);
       extraDeps = config.extraDeps or [ ];
-      perlDeps = (config.perlDeps or [ ]) ++ lib.concatMap (p: p.perlPackages or [ ]) plugins;
+      perlDeps = (config.perlDeps or [ ]) ++ lib.concatMap mkPerlDeps plugins;
     in
       symlinkJoin {
         name = "rxvt-unicode-${rxvt-unicode-unwrapped.version}";
@@ -43,4 +54,4 @@ let
       };
 
 in
-  lib.makeOverridable wrapper { }
+  lib.makeOverridable wrapper { inherit configure; }
