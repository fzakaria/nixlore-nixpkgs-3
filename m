From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tinyproxy: fix config generation handling of strings
Date: Mon, 26 May 2025 15:57:37 +0000
Message-ID: <411151.patch.51e905a84e99@nixpkgs.nixlore.dev>
In-Reply-To: <411151@nixpkgs.nixlore.dev>
References: <411151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411151/commits/51e905a84e9950969144abd71c9f62dc4257e720
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tinyproxy config has two separate string formats: unquoted and
double-quoted. A given config option uses one or the other—not both.
Instead of trying to encode or handle that for every option, leave it up
to the user. Except when we want an explicit option def (e.g. Filter),
then handle it.
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 .../modules/services/networking/tinyproxy.nix | 29 +++++++++++--------
 2 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..620742453c75 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -54,6 +54,8 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- `services.tinyproxy` changed its handling of config values to more directly match upstream. As a result, some string values may now require manual double-quoting.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index 1a6697c51e58..e200fcb488b1 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -7,32 +7,28 @@
 
 let
   cfg = config.services.tinyproxy;
+
   mkValueStringTinyproxy =
     v:
     if true == v then
       "yes"
     else if false == v then
       "no"
-    else if lib.types.path.check v then
-      ''"${v}"''
     else
       lib.generators.mkValueStringDefault { } v;
-  mkKeyValueTinyproxy =
-    {
-      mkValueString ? lib.mkValueStringDefault { },
-    }:
-    sep: k: v:
-    if null == v then "" else "${lib.strings.escape [ sep ] k}${sep}${mkValueString v}";
 
   settingsFormat = (
     pkgs.formats.keyValue {
-      mkKeyValue = mkKeyValueTinyproxy {
+      mkKeyValue = lib.generators.mkKeyValueDefault {
         mkValueString = mkValueStringTinyproxy;
       } " ";
       listsAsDuplicateKeys = true;
     }
   );
-  configFile = settingsFormat.generate "tinyproxy.conf" cfg.settings;
+
+  configFile = settingsFormat.generate "tinyproxy.conf" (
+    lib.filterAttrs (k: v: v != null) cfg.settings
+  );
 
 in
 {
@@ -42,7 +38,13 @@ in
       enable = lib.mkEnableOption "Tinyproxy daemon";
       package = lib.mkPackageOption pkgs "tinyproxy" { };
       settings = lib.mkOption {
-        description = "Configuration for [tinyproxy](https://tinyproxy.github.io/).";
+        description = ''
+          Configuration for [tinyproxy](https://tinyproxy.github.io/).
+
+          Note that whether a string-like value needs to double-quoted varies for
+          each configuration option, and, unless specified explicitly here needs
+          to be manually wrapped.
+        '';
         default = { };
         example = lib.literalExpression ''
           {
@@ -83,8 +85,11 @@ in
               Filter = lib.mkOption {
                 type = lib.types.nullOr lib.types.path;
                 default = null;
+                apply = val: if val != null then "\"${val}\"" else val;
                 description = ''
-                  Tinyproxy supports filtering of web sites based on URLs or domains. This option specifies the location of the file containing the filter rules, one rule per line.
+                  Tinyproxy supports filtering of web sites based on URLs or domains.
+                  This option specifies the location of the file containing the filter rules, one rule per line.
+                  The filename will be quoted.
                 '';
               };
             };
