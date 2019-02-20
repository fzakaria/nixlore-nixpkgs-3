From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splice.nix: poor man's implementation of Gentoo-like use-flags
Date: Wed, 20 Feb 2019 21:58:41 +0000
Message-ID: <56109.patch.49bcb0e35d99@nixpkgs.nixlore.dev>
In-Reply-To: <56109@nixpkgs.nixlore.dev>
References: <56109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56109/commits/49bcb0e35d997ab5944c62d37704d16b21ba7ba9
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, instantiate `mpv`, add

```
poorMansUseFlags = {
  pulseaudioSupport = false;
};
```

(Sure, there is `pulseaudio` option already, I wanted to propose to set `x11Support`, but setting it breaks evaluation ATM...)

Instantiate `mpv` again. Compare drvs.
---
 pkgs/top-level/splice.nix | 6 +++---
 pkgs/top-level/stage.nix  | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ec6ed357c688..e731731104ef 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -21,7 +21,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+lib: config: pkgs: actuallySplice:
 
 let
 
@@ -126,9 +126,9 @@ in
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
   callPackage = pkgs.newScope {};
 
-  callPackages = lib.callPackagesWith splicedPackagesWithXorg;
+  callPackages = lib.callPackagesWith (splicedPackagesWithXorg // (config.poorMansUseFlags or {}));
 
-  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
+  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // (config.poorMansUseFlags or {}) // extra);
 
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
