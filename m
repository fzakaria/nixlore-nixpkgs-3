From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] stdenv: support special 'all' hardening flag
Date: Thu, 13 Oct 2016 12:51:06 +0000
Message-ID: <19512.patch.4bf0576a75fc@nixpkgs.nixlore.dev>
In-Reply-To: <19512@nixpkgs.nixlore.dev>
References: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512/commits/4bf0576a75fce51d0d52b7513e117d7f7a353dd0
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it was supported before, add it here.

The implementation favors readability over performance:
The case hardeningDisable=["all"] is unnecessarily unperformant.
---
 pkgs/stdenv/generic/default.nix   |  2 +-
 pkgs/stdenv/generic/hardening.nix | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index e0155d17770b..8ff2612ae7f7 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -114,7 +114,7 @@ let
     , __propagatedImpureHostDeps ? []
     , sandboxProfile ? ""
     , propagatedSandboxProfile ? ""
-    , hardeningEnable ? [ "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow" ]
+    , hardeningEnable ? [ "all" ]
     , hardeningDisable ? [ ]
     , ... } @ attrs:
     let
diff --git a/pkgs/stdenv/generic/hardening.nix b/pkgs/stdenv/generic/hardening.nix
index b964e1069a93..05963abe6149 100644
--- a/pkgs/stdenv/generic/hardening.nix
+++ b/pkgs/stdenv/generic/hardening.nix
@@ -6,7 +6,7 @@
 }:
 let
 inherit (builtins) filter map elem;
-inherit (lib) getAttr concatMap flip;
+inherit (lib) getAttr concatMap flip attrNames;
 
 # mapping from nixpkgs hardening flags to their compiler / linker meanings
 hardeningFlagMap = {
@@ -37,8 +37,18 @@ hardeningFlagMap = {
   };
 };
 
+# handle special case enabled = "all"
+hardeningEnable' = if elem "all" hardeningEnable
+  then attrNames hardeningFlagMap
+  else hardeningEnable;
+
+# same for disable = "all"
+hardeningDisable' = if elem "all" hardeningDisable
+  then attrNames hardeningFlagMap
+  else hardeningDisable;
+
 # filter out disabled flags
-enabledFlags = filter (x: ! elem x hardeningDisable) hardeningEnable;
+enabledFlags = filter (x: ! elem x hardeningDisable') hardeningEnable';
 
 # filter out unsupported flags
 supportedEnabledFlags = filter (flip elem hardeningSupported) enabledFlags;
