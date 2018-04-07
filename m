From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: introduce meta.supported
Date: Sat, 07 Apr 2018 09:41:59 +0000
Message-ID: <38544.patch.ae2ec904197f@nixpkgs.nixlore.dev>
In-Reply-To: <38544@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544/commits/ae2ec904197f432bf6581f2c06d479a2718d5d9b
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to meta.available but is not influenced by things like
allowBroken.
---
 pkgs/stdenv/generic/check-meta.nix      | 5 +++--
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 26522ad6045e..f7dbc47b7988 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -158,6 +158,7 @@ let
     outputsToInstall = listOf str;
     position = str;
     available = bool;
+    supported = bool;
     repositories = attrsOf str;
     isBuildPythonPackage = platforms;
     schedulingPriority = int;
@@ -182,7 +183,7 @@ let
   # Check if a derivation is valid, that is whether it passes checks for
   # e.g brokenness or license.
   #
-  # Return { valid: Bool } and additionally
+  # Return { valid: Bool, supported: Bool } and additionally
   # { reason: String; errormsg: String } if it is not valid, where
   # reason is one of "unfree", "blacklisted" or "broken".
   checkValidity = attrs:
@@ -198,7 +199,7 @@ let
       { valid = false; reason = "insecure"; errormsg = "is marked as insecure"; }
     else let res = checkMeta (attrs.meta or {}); in if res != [] then
       { valid = false; reason = "unknown-meta"; errormsg = "has an invalid meta attrset:${lib.concatMapStrings (x: "\n\t - " + x) res}"; }
-    else { valid = true; };
+    else { valid = true; supported = checkPlatform attrs; };
 
   assertValidity = attrs: let
       validity = checkValidity attrs;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 46df958b8396..d20be021efd0 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -241,6 +241,7 @@ rec {
                    && (if config.checkMetaRecursively or false
                        then lib.all (d: d.meta.available or true) references
                        else true);
+          supported = validity.supported or false;
         };
 
     in
