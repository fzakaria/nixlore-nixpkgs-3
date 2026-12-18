From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] rocqPackages.CertiRocq: chain overrideAttrs directly on mkRocqDerivation
Date: Fri, 18 Dec 2026 10:28:06 +0000
Message-ID: <604141.patch.92691b0d53b0@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/92691b0d53b0db8295c7ecf4a870a9e1c31546d6
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102806.fk8pbCP0LJjTcuxnw7eCQTxrxPPLujYRmgBaquE_3Ic@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 47fb1f57d143..78b778988864 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -172,22 +172,18 @@ let
           runHook postInstall
         '';
       };
-      drv = mkRocqDerivation args;
     in
-    if package == "theories" then
-      drv.overrideAttrs (
-        old:
-        # Filtering a fetched release would require import-from-derivation.
-        lib.optionalAttrs (!lib.isDerivation old.src && old.src != "") {
-          src = builtins.path {
-            name = "source";
-            path = old.src;
-            filter = theoriesFilter old.src;
-          };
-        }
-      )
-    else
-      drv;
+    (mkRocqDerivation args).overrideAttrs (
+      old:
+      # Filtering a fetched release would require import-from-derivation.
+      lib.optionalAttrs (package == "theories" && !lib.isDerivation old.src && old.src != "") {
+        src = builtins.path {
+          name = "source";
+          path = old.src;
+          filter = theoriesFilter old.src;
+        };
+      }
+    );
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
