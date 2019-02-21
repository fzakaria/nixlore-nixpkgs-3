From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splice.nix: hybrid implementation of Gentoo-like use-flags
Date: Thu, 21 Feb 2019 17:45:11 +0000
Message-ID: <56158.patch.9ff90c95d6ae@nixpkgs.nixlore.dev>
In-Reply-To: <56158@nixpkgs.nixlore.dev>
References: <56158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56158/commits/9ff90c95d6aeaf86a811075333cadf4adec825ec
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, instantiate `mpv`, add

```
use = {
  pulseaudio = false;
};
```

Instantiate `mpv` again. Compare drvs.
---
 pkgs/top-level/splice.nix | 21 ++++++++++++++++++---
 pkgs/top-level/stage.nix  |  2 +-
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ec6ed357c688..f569a3d9d498 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -21,7 +21,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+lib: config: pkgs: actuallySplice:
 
 let
 
@@ -116,6 +116,21 @@ let
     "callPackage" "newScope" "overrideScope" "packages"
   ];
 
+  useDefinitions = {
+    pulseaudio = value: if value then {} else {
+      pulseaudio = null;
+      libpulseaudio = null;
+      pulseSupport = false;
+      pulseaudioFull = null;
+      pulseaudioSupport = false;
+      libpulseaudio-vanilla = null;
+    };
+  };
+
+  useFlags = config.use or {};
+
+  useFlagsExtra = lib.foldl' (acc: x: acc // x) {} (map (n: useDefinitions.${n} useFlags.${n}) (lib.attrNames useFlags));
+
 in
 
 {
@@ -126,9 +141,9 @@ in
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
   callPackage = pkgs.newScope {};
 
-  callPackages = lib.callPackagesWith splicedPackagesWithXorg;
+  callPackages = lib.callPackagesWith (splicedPackagesWithXorg // useFlagsExtra);
 
-  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
+  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // useFlagsExtra // extra);
 
   # Haskell package sets need this because they reimplement their own
   # `newScope`.
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 6ca370e0b9b7..b94aa57664c0 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -86,7 +86,7 @@ let
     inherit (hostPlatform) system;
   };
 
-  splice = self: super: import ./splice.nix lib self (buildPackages != null);
+  splice = self: super: import ./splice.nix lib config self (buildPackages != null);
 
   allPackages = self: super:
     let res = import ./all-packages.nix
