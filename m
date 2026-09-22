From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/fail2ban: add `actions` and `filters` options
Date: Tue, 22 Sep 2026 08:07:14 +0000
Message-ID: <565770.patch.151ec911c187@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/151ec911c187a8f3733b2bfe7721c1a1ef188c8f
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are more powerful than the existing `filter` option by allowing
existing actions/filters to be overridden without touching `environment.etc`.

In addition, the ability to process lists was extended to the `actions`,
`filters` and `jails` options and a note was added to prevent errors
when handling multiline values.

Also, the names of the filters defined in `jails` where changed to prevent
accidentally overriding existing ones.
---
 .../manual/release-notes/rl-2705.section.md   |   3 +
 nixos/modules/services/security/fail2ban.nix  | 164 +++++++++++++-----
 2 files changed, 125 insertions(+), 42 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..a6c722d858a4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -104,6 +104,9 @@
 
 - [](#opt-services.bootvine.kmscon.enable) runs bootvine inside kmscon in the initrd, in stage 2 and at shutdown, so it draws with a TrueType font from [](#opt-services.kmscon.config) and [](#opt-fonts.packages). It defaults to [](#opt-services.kmscon.enable).
 
+- `services.fail2ban` now has options for specifying custom [`actions`](#opt-services.fail2ban.actions) and [`filters`](#opt-services.fail2ban.filters) or overriding existing ones, replacing manually doing so via [`environment.etc`](#opt-environment.etc).
+  Additionally, multiline values in the configuration can now be specified as lists.
+
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
   - The software rendering session (cinnamon2d) has been removed.
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index a8a158b8e89c..300b2c0ff265 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -7,43 +7,35 @@
 let
   cfg = config.services.fail2ban;
 
-  settingsFormat = pkgs.formats.keyValue { };
-
   mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
 
-  configFormat = pkgs.formats.ini {
-    inherit mkKeyValue;
+  # the configparser module parses indented continuation lines as a multiline string,
+  # see https://docs.python.org/3/library/configparser.html#supported-ini-file-structure
+  listToValue = lib.concatMapStringsSep "\n  " (lib.generators.mkValueStringDefault { });
+
+  settingsFormat = pkgs.formats.keyValue {
+    inherit listToValue;
   };
 
-  filterFormat = pkgs.formats.ini {
-    inherit mkKeyValue;
-    # Filters parse indented continuation lines as list elements
-    listToValue = lib.concatMapStringsSep "\n  " (lib.generators.mkValueStringDefault { });
+  configFormat = pkgs.formats.ini {
+    inherit mkKeyValue listToValue;
   };
 
+  mkInlineFilterName = name: "nixos-${name}";
+
   mkJailConfig =
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if builtins.isString attrs.filter then attrs.filter else name;
+      filter = if builtins.isString attrs.filter then attrs.filter else mkInlineFilterName name;
     }
     // attrs.settings;
 
-  mkFilter =
-    name: attrs:
-    lib.nameValuePair "fail2ban/filter.d/${name}.conf" {
-      source = filterFormat.generate "filter.d/${name}.conf" attrs.filter;
-    };
-
   fail2banConf = configFormat.generate "fail2ban.local" cfg.daemonSettings;
 
   strJails = lib.filterAttrs (_: builtins.isString) cfg.jails;
   attrsJails = lib.filterAttrs (_: builtins.isAttrs) cfg.jails;
 
-  filters = lib.mapAttrs' mkFilter (
-    lib.filterAttrs (_: v: v.filter != null && !builtins.isString v.filter) attrsJails
-  );
-
   jailConf =
     let
       configFile = configFormat.generate "jail.local" (
@@ -78,6 +70,21 @@ let
 
     [DEFAULT]
   '';
+
+  mkLocal =
+    type: name: attrs:
+    lib.nameValuePair "fail2ban/${type}.d/${name}.local" {
+      source = configFormat.generate "${type}.d/${name}.local" attrs;
+    };
+  mkInlineFilter = name: attrs: mkLocal "filter" (mkInlineFilterName name) attrs.filter;
+
+  inlineFilters = (
+    lib.mapAttrs' mkInlineFilter (
+      lib.filterAttrs (_: v: v.filter != null && !lib.isString v.filter) attrsJails
+    )
+  );
+  explicitFilters = (lib.mapAttrs' (mkLocal "filter") cfg.filters);
+  explicitActions = (lib.mapAttrs' (mkLocal "action") cfg.actions);
 in
 
 {
@@ -309,7 +316,7 @@ in
                     };
 
                     filter = lib.mkOption {
-                      type = nullOr (either str filterFormat.type);
+                      type = nullOr (either str configFormat.type);
 
                       default = null;
                       description = "Content of the filter used for this jail.";
@@ -332,18 +339,79 @@ in
           {command}`iptables`) that is triggered when a
           filter applied to a log file triggers more than a certain
           number of times in a certain time period.  Actions are
-          defined in {file}`/etc/fail2ban/action.d`,
-          while filters are defined in
-          {file}`/etc/fail2ban/filter.d`.
+          defined by [](#opt-services.fail2ban.actions), while
+          filters are defined by [](#opt-services.fail2ban.filters).
 
           NixOS comes with a default `sshd` jail;
           for it to work well,
           [](#opt-services.openssh.settings.LogLevel) should be set to
-          `"VERBOSE"` or higher so that fail2ban
+          `"VERBOSE"` or higher so that Fail2ban
           can observe failed login attempts.
           This module sets it to `"VERBOSE"` if
-          not set otherwise, so enabling fail2ban can make SSH logs
+          not set otherwise, so enabling Fail2ban can make SSH logs
           more verbose.
+
+          ::: {.important}
+          Specify multi-line values as lists to avoid them being parsed
+          as separate key-value pairs by Fail2ban.
+        '';
+      };
+
+      actions = lib.mkOption {
+        default = { };
+        example = lib.literalExpression ''
+          {
+            sendmail-common.Definition = {
+              # don't send mail on startup and shutdown
+              actionstart = "";
+              actionstop = "";
+            };
+          }
+        '';
+        type = lib.types.attrsOf configFormat.type;
+        description = ''
+          The configurations of additional Fail2ban "actions", which
+          contain commands to be executed upon certain events.
+
+          The resulting configuration files have a `.local` suffix, which
+          results in actions distributed alongside Fail2ban being
+          overridden (but not replaced) should they carry the same name.
+
+          ::: {.important}
+          Specify multi-line values as lists to avoid them being parsed
+          as separate key-value pairs by Fail2ban.
+        '';
+      };
+
+      filters = lib.mkOption {
+        default = { };
+        example = lib.literalExpression ''
+          {
+            example = {
+              INCLUDES.before = "common.conf";
+              Definition = {
+                failregex = [
+                  "^%(__prefix_line)s<HOST>: Login failed:"
+                  "^%(__prefix_line)s<HOST>: Two-factor challenge failed:"
+                  "^%(__prefix_line)s<HOST>: Trusted domain error."
+                ];
+                journalmatch = "_SYSTEMD_UNIT=example.service";
+              };
+            };
+          }
+        '';
+        type = lib.types.attrsOf configFormat.type;
+        description = ''
+          The configurations of additional Fail2ban "filters", which specify
+          how log files are processed to extract authentication failures.
+
+          The resulting configuration files have a `.local` suffix, which
+          results in filters distributed alongside Fail2ban being
+          overridden (but not replaced) should they carry the same name.
+
+          ::: {.important}
+          Specify multi-line values as lists to avoid them being parsed
+          as separate key-value pairs by Fail2ban.
         '';
       };
 
@@ -369,29 +437,41 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    environment.etc = {
-      "fail2ban/fail2ban.local".source = fail2banConf;
-      "fail2ban/jail.local".source = jailConf;
-      "fail2ban/fail2ban.conf".source = "${cfg.package}/etc/fail2ban/fail2ban.conf";
-      "fail2ban/jail.conf".source = "${cfg.package}/etc/fail2ban/jail.conf";
-      "fail2ban/paths-common.conf".source = "${cfg.package}/etc/fail2ban/paths-common.conf";
-      "fail2ban/paths-nixos.conf".source = pathsConf;
-      "fail2ban/action.d".source = "${cfg.package}/etc/fail2ban/action.d/*.conf";
-      "fail2ban/filter.d".source = "${cfg.package}/etc/fail2ban/filter.d/*.conf";
-    }
-    // filters;
+    environment.etc = lib.mkMerge [
+      {
+        "fail2ban/fail2ban.conf".source = "${cfg.package}/etc/fail2ban/fail2ban.conf";
+        "fail2ban/fail2ban.local".source = fail2banConf;
+        "fail2ban/jail.conf".source = "${cfg.package}/etc/fail2ban/jail.conf";
+        "fail2ban/jail.local".source = jailConf;
+        "fail2ban/paths-common.conf".source = "${cfg.package}/etc/fail2ban/paths-common.conf";
+        "fail2ban/paths-nixos.conf".source = pathsConf;
+        "fail2ban/action.d".source = "${cfg.package}/etc/fail2ban/action.d/*.conf";
+        "fail2ban/filter.d".source = "${cfg.package}/etc/fail2ban/filter.d/*.conf";
+      }
+      inlineFilters
+      explicitFilters
+      explicitActions
+    ];
 
     systemd.packages = [ cfg.package ];
     systemd.services.fail2ban = {
       wantedBy = [ "multi-user.target" ];
       partOf = lib.optional config.networking.firewall.enable "firewall.service";
 
-      restartTriggers = [
-        fail2banConf
-        jailConf
-        pathsConf
-      ]
-      ++ lib.mapAttrsToList (_: v: v.source) filters;
+      restartTriggers =
+        let
+          generatedFiles = etcEntries: map (entry: entry.source) (lib.attrValues etcEntries);
+        in
+        lib.concatLists [
+          [
+            fail2banConf
+            jailConf
+            pathsConf
+          ]
+          (generatedFiles inlineFilters)
+          (generatedFiles explicitFilters)
+          (generatedFiles explicitActions)
+        ];
 
       path = [
         cfg.package
