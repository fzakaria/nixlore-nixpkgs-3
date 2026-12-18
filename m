From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] rocqPackages.CertiRocq: inline the theories source filter
Date: Fri, 18 Dec 2026 10:28:07 +0000
Message-ID: <604141.patch.422e47265f2a@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/422e47265f2a7bc72b28acc3cab93a5c5c38adb6
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102807.Y01cPC8Vq28sv6hpAaPMqUYHc2jFbEzg4R9kCBl9R9Y@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 78b778988864..f5bac467fb18 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -98,14 +98,6 @@ let
     };
   };
 
-  # Filter local checkouts before building so plugin changes keep the same cache key.
-  theoriesFilter =
-    src: path: _:
-    let
-      rel = lib.removePrefix "${toString src}/" path;
-    in
-    rel == "dune-project" || rel == "theories" || lib.hasPrefix "theories/" rel;
-
   certirocq_ =
     package:
     let
@@ -175,12 +167,18 @@ let
     in
     (mkRocqDerivation args).overrideAttrs (
       old:
+      # Filter local checkouts so plugin changes keep the same theories cache key.
       # Filtering a fetched release would require import-from-derivation.
       lib.optionalAttrs (package == "theories" && !lib.isDerivation old.src && old.src != "") {
         src = builtins.path {
           name = "source";
           path = old.src;
-          filter = theoriesFilter old.src;
+          filter =
+            path: _:
+            let
+              rel = lib.removePrefix "${toString old.src}/" path;
+            in
+            rel == "dune-project" || rel == "theories" || lib.hasPrefix "theories/" rel;
         };
       }
     );
