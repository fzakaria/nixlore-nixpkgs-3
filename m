From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules
Date: Sun, 20 Dec 2026 06:28:20 +0000
Message-ID: <604952.patch.b0ff6dc03209@nixpkgs.nixlore.dev>
In-Reply-To: <604952@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952/commits/b0ff6dc0320902976180aa2395b2af3f6647d8fc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220062820.O3R2kE1KELir96EP3jIPcOHk65fsvQpho-RbvkCT1Nw@z>

---
 .../home-automation/home-assistant.nix        | 22 +++++++++++++++----
 .../custom-lovelace-modules/README.md         | 17 +++++++++++---
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index d7adc725c4a5..7580dfcddc14 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -143,10 +143,24 @@ let
 
   # Create parts of the lovelace config that reference lovelace modules as resources
   customLovelaceModulesResources = {
-    lovelace.resources = map (card: {
-      url = "/local/nixos-lovelace-modules/${card.entrypoint or (card.pname + ".js")}?${card.version}";
-      type = "module";
-    }) cfg.customLovelaceModules;
+    lovelace.resources =
+      let
+        mkResource = entrypoint: version: {
+          url = "/local/nixos-lovelace-modules/${entrypoint}?${version}";
+          type = "module";
+        };
+      in
+      lib.concatMap (
+        card:
+        map (
+          entrypoint:
+          lib.warnIf (card ? entrypoint)
+            "${card.pname} uses legacy passthru.entrypoint, rename it to passthru.entrypoints"
+            mkResource
+            entrypoint
+            card.version
+        ) (card.entrypoints or [ card.entrypoint or (card.pname + ".js") ])
+      ) cfg.customLovelaceModules;
   };
 
   # Create a directory that holds all lovelace themes
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/README.md b/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
index e9bf6de1a747..e6d382596f01 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
@@ -2,12 +2,23 @@
 
 ## Entrypoint
 
-Every lovelace module has an entrypoint in the form of a `.js` file. By
-default the nixos module will try to load `${pname}.js` when a module is
+Every lovelace module has at least one entrypoint in the form of a `.js` file.
+By default the nixos module will try to load `${pname}.js` when a module is
 configured.
 
 The entrypoint used can be overridden in `passthru` like this:
 
 ```nix
-{ passthru.entrypoint = "demo-card-bundle.js"; }
+{ passthru.entrypoints = "demo-card-bundle.js"; }
+```
+
+or multiple ones:
+
+```nix
+{
+  passthru.entrypoints = [
+    "demo-card.js"
+    "demo-editor-card.js"
+  ];
+}
 ```
