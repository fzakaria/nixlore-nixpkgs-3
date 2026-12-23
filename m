From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/froide: compile Django locale files
Date: Wed, 23 Dec 2026 14:35:44 +0000
Message-ID: <606442.patch.403796bfbe72@nixpkgs.nixlore.dev>
In-Reply-To: <606442@nixpkgs.nixlore.dev>
References: <606442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606442/commits/403796bfbe725d1068262d9e8edf278553eb4686
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143544.QwR8ghaJxJf_e5Hv7lhcx9WkktgiAmY3aSZEQXw2txU@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 nixos/modules/services/web-apps/froide.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/web-apps/froide.nix b/nixos/modules/services/web-apps/froide.nix
index 8949efddad41..244f0d23cbf4 100644
--- a/nixos/modules/services/web-apps/froide.nix
+++ b/nixos/modules/services/web-apps/froide.nix
@@ -23,6 +23,22 @@ let
     }
   ) cfg.extraApps;
 
+  localeDir =
+    pkgs.runCommand "froide-locale"
+      {
+        nativeBuildInputs = [ pkgs.buildPackages.gettext ];
+      }
+      ''
+        mkdir -p "$out"
+        cp -r "${cfg.package}/${python.sitePackages}/froide/locale/." "$out/"
+        chmod -R u+w "$out"
+        find "$out" -name '*.po' -exec sh -c '
+          for po; do
+            msgfmt -o "''${po%.po}.mo" "$po"
+          done
+        ' sh {} +
+      '';
+
   settings = lib.recursiveUpdate {
     DEBUG = false;
     ALLOWED_HOSTS = [
@@ -45,6 +61,7 @@ let
     STATIC_ROOT = "${cfg.dataDir}/static";
     MEDIA_ROOT = "${cfg.dataDir}/media";
     FRONTEND_BUILD_DIR = "${cfg.package}/${python.sitePackages}/froide/build";
+    LOCALE_PATHS = [ "${localeDir}" ];
     EXTRA_APPS = lib.unique (lib.concatMap (app: app.installedApps ++ [ app.module ]) extraApps);
     EXTRA_SETTINGS_MODULES = lib.filter (m: m != null) (map (app: app.settingsModule) extraApps);
     CELERY_TASK_ALWAYS_EAGER = true;
