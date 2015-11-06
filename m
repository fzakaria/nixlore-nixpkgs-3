From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Add maybeApplyAbiCompatiblePatches, as well as the quickfixPackages argument.
Date: Fri, 06 Nov 2015 22:10:48 +0000
Message-ID: <10851.patch.187776fc1fde@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/187776fc1fde9de34c73fea475140d6928c5e9d3
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 4896065bbe1e..ecb33ca60b48 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -40,6 +40,11 @@
     all = import ./all-packages.nix;
     aliases = import ./aliases.nix;
   }
+
+  # Additional list of packages, similar to defaultPackages, which is used
+  # to apply security fixes to a few packages which would be compiled, and
+  # to patch any of their dependencies, to have a fast turn-around.
+, quickfixPackages ? null
 }:
 
 
@@ -159,5 +164,21 @@ let
                 lib.extends trivialBuilders (
                   lib.extends stdenvAdapters (
                     self: {})))))));
+
+  # Apply ABI compatible fixes:
+  #  1. This will cause the recompilation of packages which have a different
+  #     derivation in quickfix, than what they have in the default packages.
+  #  2. This will patch any of the dependencies to substitute the hash of
+  #     the default packages by the corresponding hash of the quickfix
+  #     packages which got recompiled.
+  #
+  # If there is no quickfix to apply, or if we are bootstrapping the
+  # compilation environment, then there is no need for making any patches.
+  maybeApplyAbiCompatiblePatches = pkgs:
+    if bootStdenv == null && quickfixPackages != null then
+      throw "NYI"
+    else
+      pkgs;
+
 in
-  pkgs
+  maybeApplyAbiCompatiblePatches pkgs
