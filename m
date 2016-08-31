From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/59] release.nix: add a way to blacklist module tests
Date: Wed, 31 Aug 2016 05:14:48 +0000
Message-ID: <18142.patch.fb3a567c7909@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/fb3a567c7909f897d562daa44f0fed7cc21ad0b1
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 7f62cc79beff..ae3b9bf663dc 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -74,12 +74,17 @@ let
       });
   }).config));
 
+  # list of blacklisted module tests that shouldn't end in `tests.module`
+  # example: blacklistedModuleTests = [ "panamax" ];
+  blacklistedModuleTests = [ ];
+
   # Gather tests declared in modules meta.tests
   # args is a set of { "testName" = { extra args }; } to override test arguments, typically systems
   moduleTests = args:
     let tests = (import lib/eval-config.nix { modules = []; }).config.meta.tests;
+        filteredTests = filterAttrs (k: _: !(elem k blacklistedModuleTests)) tests;
         args' = k: attrByPath [k] {} args;
-    in mapAttrs (k: v: callTest (head v).value (args' k)) tests;
+    in mapAttrs (k: v: callTest (head v).value (args' k)) filteredTests;
 
 in rec {
 
