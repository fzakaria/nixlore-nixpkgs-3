From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/bulwark: add themes support
Date: Fri, 16 Oct 2026 17:47:14 +0000
Message-ID: <574920.patch.df13dc1dba3b@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/df13dc1dba3bda9eb766b73b14aa19e65269ca43
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174714.9eyIsh9pjM_M2Q0aa1qCNReN4mMKvb-UX7AiVykW-0E@z>

---
 nixos/modules/services/web-apps/bulwark.nix | 55 +++++++++++++-
 pkgs/by-name/bu/bulwark/themes.nix          | 79 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 135 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bu/bulwark/themes.nix

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index a25bc2d10d14..9b8a5e6c9ffc 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -27,7 +27,9 @@ let
     mkPackageOption
     nameValuePair
     naturalSort
+    optional
     optionalAttrs
+    pathIsRegularFile
     recursiveUpdate
     trivial
     ;
@@ -642,7 +644,12 @@ in
           };
           forceEnabledThemes = mkOption {
             type = listOf str;
-            default = [ ];
+            default = map (theme: theme.package.themeName) (filter (theme: theme.forceEnabled) cfg.themes);
+            defaultText = literalExpression ''
+              map (theme: theme.package.themeName) (
+                filter (theme: theme.forceEnabled) config.services.bulwark.themes
+              );
+            '';
             description = "Force-enabled Themes";
           };
         };
@@ -703,6 +710,52 @@ in
       '';
       description = "Additional plugins to be used.";
     };
+
+    themes = mkOption {
+      type = listOf (submodule {
+        options = {
+          package = mkOption {
+            type = package;
+            description = "Theme package";
+          };
+          forceEnabled = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether this theme is force-enabled (users cannot disable).";
+          };
+          config = mkOption {
+            type = submodule {
+              freeformType = format.type;
+            };
+            default = { };
+            description = "Theme configuration";
+          };
+        };
+      });
+      default = [ ];
+      example = literalExpression ''
+        with pkgs.bulwark-themes; [
+          {
+            package = bolt;
+            forceEnabled = true;
+          }
+        ] ++ [
+          {
+            package = mkBulwarkTheme (finalAttrs: {
+              pname = "bolt";
+              version = "1.0.0";
+              src = fetchzip {
+                url = "https://extensions.bulwarkmail.org/api/v1/bundle/bolt/$${finalAttrs.version}";
+                hash = "sha256-KeaUzCQfL6Bnv4qzzts3KM41NdvcepBLSL0PD3U0PCo=";
+                extension = "zip";
+                stripRoot = false;
+              };
+            });
+          }
+        ]
+      '';
+      description = "Additional themes to be used.";
+    };
   };
 
   config = mkIf cfg.enable {
diff --git a/pkgs/by-name/bu/bulwark/themes.nix b/pkgs/by-name/bu/bulwark/themes.nix
new file mode 100644
index 000000000000..9f642352a34d
--- /dev/null
+++ b/pkgs/by-name/bu/bulwark/themes.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchzip,
+  nix-update,
+  nix-update-script,
+  writeShellScript,
+  curl,
+  jq,
+  coreutils,
+}:
+let
+  mkBulwarkTheme =
+    f:
+    let
+      fromSource = !((lib.fix f).src ? extension && (lib.fix f).src.extension == "zip");
+    in
+    stdenvNoCC.mkDerivation (
+      finalAttrs:
+      let
+        attrs = f finalAttrs;
+      in
+      attrs
+      // rec {
+        themeName = lib.removePrefix "bulwark-theme-" attrs.pname;
+
+        strictDeps = true;
+
+        installPhase = ''
+          runHook preInstall
+
+          install -Dm644 -t $out manifest.json theme.css
+          if [ -f "skin.css" ]; then
+            install -Dm644 -t $out skin.css
+          fi
+
+          runHook postInstall
+        '';
+
+        # nix-update cannot discover versions on the extension store, so ask
+        # its API for the latest one and let nix-update fix the hashes.
+        passthru.updateScript =
+          if fromSource then
+            nix-update-script { }
+          else
+            writeShellScript "update-${attrs.pname}" ''
+              set -euo pipefail
+              version=$(${lib.getExe curl} -sSf https://extensions.bulwarkmail.org/api/v1/extension/${themeName} \
+                | ${lib.getExe jq} -r '.data.versions[].version' \
+                | ${coreutils}/bin/sort -V | ${coreutils}/bin/tail -n1)
+              exec ${lib.getExe nix-update} bulwark-themes.${themeName} --version="$version"
+            '';
+      }
+    );
+in
+{
+
+  inherit mkBulwarkTheme;
+
+  bolt = mkBulwarkTheme (finalAttrs: {
+    pname = "bulwark-theme-bolt";
+    version = "2.0.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "themes";
+      tag = "bolt@${finalAttrs.version}";
+      hash = "sha256-H7ugY6yG+YYCV6TedpBRBQHG2lWh6baHcwsfY9R48YQ=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/bolt";
+    meta = {
+      description = "Makes Bulwark look like the Thunderbird desktop app";
+      homepage = "https://extensions.bulwarkmail.org/extension/bolt";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e17c94ab66c..db522941f45f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7078,6 +7078,8 @@ with pkgs;
 
   bulwark-plugins = recurseIntoAttrs (callPackage ../by-name/bu/bulwark/plugins.nix { });
 
+  bulwark-themes = recurseIntoAttrs (callPackage ../by-name/bu/bulwark/themes.nix { });
+
   cassandra_4 = callPackage ../servers/nosql/cassandra/4.nix {
     # Effective Cassandra 4.0.2 there is full Java 11 support
     #  -- https://cassandra.apache.org/doc/latest/cassandra/new/java11.html
