From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/customisation.nix: add addToPassthru
Date: Fri, 10 Jan 2020 19:52:28 +0000
Message-ID: <77466.patch.ef67da8f9354@nixpkgs.nixlore.dev>
In-Reply-To: <77466@nixpkgs.nixlore.dev>
References: <77466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77466/commits/ef67da8f9354195532ee8ece47b81bcac9180c5e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 21 +++++++++++++++++++++
 lib/default.nix       |  4 ++--
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ac234e3b8c6f..e2c33a564487 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -159,6 +159,27 @@ rec {
       outPath = assert condition; drv.outPath;
     };
 
+    /* Add a field to a derivation’s passthru. Will refuse to add a field that is already there.
+
+       Type: { name: string, value: any } -> drv -> drv
+
+       Example:
+         (addToPassthru
+           { name = "foo"; value = "bar"; }
+           pkgs.hello).passthru.foo
+         => "bar"
+    */
+    addToPassthru =
+      # field to add
+      {name, value}:
+      # derivation to add field to
+      drv:
+      assert (lib.assertMsg (!drv ? ${name})
+        "${lib.generators.toPretty {} drv} already has attribute `${name}`, refusing to add to passthru");
+        drv.overrideAttrs (old: {
+          passthru = old.passthru or {} // { ${name} = value; };
+        });
+
   /* Strip a derivation of all non-essential attributes, returning
      only those needed by hydra-eval-jobs. Also strictly evaluate the
      result to ensure that there are no thunks kept alive to prevent
diff --git a/lib/default.nix b/lib/default.nix
index 5abafe1b2acf..966b5f6c6f0d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -93,8 +93,8 @@ let
     inherit (stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (customisation) overrideDerivation makeOverridable
-      callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope;
+      callPackageWith callPackagesWith extendDerivation addToPassthru
+      hydraJob makeScope;
     inherit (meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet;
