From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stdenv.hardening: performance optimization
Date: Thu, 13 Oct 2016 12:51:09 +0000
Message-ID: <19512.patch.d62d4382f1fc@nixpkgs.nixlore.dev>
In-Reply-To: <19512@nixpkgs.nixlore.dev>
References: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512/commits/d62d4382f1fcfeacc72a82aa3fcf135904ea9837
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/hardening.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/stdenv/generic/hardening.nix b/pkgs/stdenv/generic/hardening.nix
index 05963abe6149..f2fbfb79349d 100644
--- a/pkgs/stdenv/generic/hardening.nix
+++ b/pkgs/stdenv/generic/hardening.nix
@@ -37,23 +37,14 @@ hardeningFlagMap = {
   };
 };
 
-# handle special case enabled = "all"
-hardeningEnable' = if elem "all" hardeningEnable
-  then attrNames hardeningFlagMap
-  else hardeningEnable;
+enabledFlags =
+  if elem "all" hardeningDisable then []
+  else filter (x: ! elem x hardeningDisable) (
+    if elem "all" hardeningEnable then hardeningSupported
+    else filter (flip elem hardeningSupported) hardeningEnable
+  );
 
-# same for disable = "all"
-hardeningDisable' = if elem "all" hardeningDisable
-  then attrNames hardeningFlagMap
-  else hardeningDisable;
-
-# filter out disabled flags
-enabledFlags = filter (x: ! elem x hardeningDisable') hardeningEnable';
-
-# filter out unsupported flags
-supportedEnabledFlags = filter (flip elem hardeningSupported) enabledFlags;
-
-enabledFlagsMap = map (flip getAttr hardeningFlagMap) supportedEnabledFlags;
+enabledFlagsMap = map (flip getAttr hardeningFlagMap) enabledFlags;
 
 in {
   hardeningCFlags = concatMap (x: x.C or []) enabledFlagsMap;
