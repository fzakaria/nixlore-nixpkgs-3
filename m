From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: Remove isArm (use isAarch32 instead)
Date: Wed, 05 Feb 2020 19:00:44 +0000
Message-ID: <79291.patch.5d4821141bde@nixpkgs.nixlore.dev>
In-Reply-To: <79291@nixpkgs.nixlore.dev>
References: <79291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79291/commits/5d4821141bde599d6e40c14049b0d23bfc367b57
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isArm has been deprecated for three releases.  All references have been
removed.  Tree-wide substitution was performed in #37401 21 months ago.
---
 lib/systems/inspect.nix         | 3 ---
 pkgs/stdenv/generic/default.nix | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d1980c6dff81..01dcf0787dfa 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -55,9 +55,6 @@ rec {
 
     isEfi          = map (family: { cpu.family = family; })
                        [ "x86" "arm" "aarch64" ];
-
-    # Deprecated after 18.03
-    isArm = isAarch32;
   };
 
   matchAnyAttrs = patterns:
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index df2d35d541b8..77d70e84258d 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -137,9 +137,6 @@ let
         isi686 isx86_32 isx86_64
         is32bit is64bit
         isAarch32 isAarch64 isMips isBigEndian;
-      isArm = lib.warn
-        "`stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead"
-        hostPlatform.isAarch32;
 
       # The derivation's `system` is `buildPlatform.system`.
       inherit (buildPlatform) system;
