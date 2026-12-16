From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio-plugins: test that OBS loads each plugin
Date: Wed, 16 Dec 2026 06:31:38 +0000
Message-ID: <603079.patch.84b40adfd0e8@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079/commits/84b40adfd0e8ca3faf0361b5e973bea879e54a58
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every plugin gets passthru.tests.obs-studio, which starts OBS with it on
Xvfb and Mesa's software renderer, and fails if a module fails to open
or none of the plugin's modules is loaded.
---
 .../ob/obs-studio-plugin-set/plugins.nix      | 25 ++++++++---
 .../ob/obs-studio-plugin-set/test-plugin.nix  | 42 +++++++++++++++++++
 2 files changed, 61 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix
index 3bf134233034..6542b919f9d1 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix
@@ -3,13 +3,26 @@
   callPackage,
 }:
 lib.packagesFromDirectoryRecursive {
-  # Add the obs team to every plugin in the set
+  # Add the obs team to every plugin in the set, and a test that OBS loads it,
+  # with the OBS it is built for
   callPackage =
     path: args:
-    (callPackage path args).overrideAttrs (prevAttrs: {
-      meta = prevAttrs.meta // {
-        teams = (prevAttrs.meta.teams or [ ]) ++ [ lib.teams.obs ];
-      };
-    });
+    let
+      testPlugin = callPackage ./test-plugin.nix (
+        lib.optionalAttrs (args ? obs-studio) { inherit (args) obs-studio; }
+      );
+    in
+    (callPackage path args).overrideAttrs (
+      finalAttrs: prevAttrs: {
+        meta = prevAttrs.meta // {
+          teams = (prevAttrs.meta.teams or [ ]) ++ [ lib.teams.obs ];
+        };
+        passthru = prevAttrs.passthru or { } // {
+          tests = prevAttrs.passthru.tests or { } // {
+            obs-studio = testPlugin finalAttrs.finalPackage;
+          };
+        };
+      }
+    );
   directory = ./plugins;
 }
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix b/pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix
new file mode 100644
index 000000000000..4062a7e43819
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  cacert,
+  runCommand,
+  xvfb-run,
+  mesa,
+  wrapOBS,
+  obs-studio,
+}:
+
+# Checks that OBS loads the plugin.
+plugin:
+
+let
+  obs = wrapOBS.override { inherit obs-studio; } { plugins = [ plugin ]; };
+in
+runCommand "${plugin.name}-obs-studio-test"
+  {
+    nativeBuildInputs = [
+      xvfb-run
+      cacert
+    ];
+    meta.platforms = lib.platforms.linux;
+  }
+  ''
+    export HOME=$(mktemp -d) XDG_CONFIG_HOME=$(mktemp -d)
+    export __EGL_VENDOR_LIBRARY_FILENAMES=${mesa}/share/glvnd/egl_vendor.d/50_mesa.json
+
+    xvfb-run timeout -k 10 -s INT 20 ${lib.getExe obs} --verbose --minimize-to-tray >obs.log 2>&1 || status=$?
+    cat obs.log
+
+    # timeout exits with 124 if OBS was still running
+    if [ "''${status:-0}" -ne 124 ]; then
+      echo "OBS exited before the timeout, with status ''${status:-0}"
+      exit 1
+    fi
+
+    grep 'module failed to open' obs.log && exit 1
+    grep -E "Loading module: ($(cd ${plugin}/lib && ls obs-plugins/*.so obs-modules/plugins/*.so 2>/dev/null | xargs -n1 basename | paste -sd'|'))\$" obs.log
+
+    touch $out
+  ''
