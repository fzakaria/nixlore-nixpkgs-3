From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos/journald: add namespaces option
Date: Thu, 31 Dec 2026 11:25:21 +0000
Message-ID: <609787.patch.682123583d0f@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/682123583d0fe5e72404dc3f43e74031afb5dc72
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112521.i3No1J09cf4hHzo-F00EOwYF_YELGyjfxWyiHgUJCMc@z>

Add services.journald.namespaces.<name>.settings.Journal, rendered to
/etc/systemd/journald@<name>.conf. Services join a namespace via
serviceConfig.LogNamespace.

Namespaced journald instances only read their own journald@<name>.conf,
not journald.conf, so restart each instance on changes to its own
config instead of putting a journald.conf restart trigger on the
systemd-journald@ template.

Assisted-by: Claude (claude-opus-5-5)
---
 .../modules/system/boot/systemd/journald.nix  | 74 ++++++++++++++++---
 1 file changed, 63 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index b7659b5e2871..29da6ffa6d0c 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -60,9 +60,44 @@ in
         freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
       };
     };
+    services.journald.namespaces = lib.mkOption {
+      default = { };
+      example = {
+        postfix.settings.Journal = {
+          Storage = "persistent";
+          MaxRetentionSec = "14day";
+        };
+      };
+      description = ''
+        Options for systemd journal namespaces. See "Journal Namespaces"
+        section of {manpage}`systemd-journald.service(8)`.
+      '';
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options.settings.Journal = lib.mkOption {
+            default = { };
+            example = {
+              Storage = "volatile";
+            };
+            description = ''
+              Options for this journal namespace. See {manpage}`journald.conf(5)`
+              man page for available options.
+            '';
+            type = lib.types.submodule {
+              freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
+            };
+          };
+        }
+      );
+    };
   };
 
   config = {
+    assertions = lib.mapAttrsToList (name: _: {
+      assertion = builtins.match "[A-Za-z0-9:_.-]+" name != null;
+      message = "services.journald.namespaces: `${name}` is not a valid journal namespace name. Must match this regex [A-Za-z0-9:_.-]+";
+    }) cfg.namespaces;
+
     services.journald.settings.Journal = {
       # "keep" isn't systemd's default since v258, so set it explicitly.
       Audit = lib.mkOptionDefault "keep";
@@ -89,19 +124,36 @@ in
       "sockets.target"
     ];
 
-    environment.etc."systemd/journald.conf".text =
-      utils.systemdUtils.lib.settingsToSections cfg.settings;
+    environment.etc = {
+      "systemd/journald.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
+    }
+    // lib.mapAttrs' (
+      name: ns:
+      lib.nameValuePair "systemd/journald@${name}.conf" {
+        text = utils.systemdUtils.lib.settingsToSections ns.settings;
+      }
+    ) cfg.namespaces;
 
     users.groups.systemd-journal.gid = config.ids.gids.systemd-journal;
 
-    systemd.services.systemd-journal-flush.restartIfChanged = false;
-    systemd.services.systemd-journald.restartTriggers = [
-      config.environment.etc."systemd/journald.conf".source
-    ];
-    systemd.services.systemd-journald.stopIfChanged = false;
-    systemd.services."systemd-journald@".restartTriggers = [
-      config.environment.etc."systemd/journald.conf".source
-    ];
-    systemd.services."systemd-journald@".stopIfChanged = false;
+    systemd.services = {
+      systemd-journal-flush.restartIfChanged = false;
+      systemd-journald.restartTriggers = [
+        config.environment.etc."systemd/journald.conf".source
+      ];
+      systemd-journald.stopIfChanged = false;
+      "systemd-journald@".stopIfChanged = false;
+    }
+    # Namespaced instances only read journald@<name>.conf (plus drop-ins),
+    # never journald.conf, so trigger restarts on their own file.
+    // lib.mapAttrs' (
+      name: _:
+      lib.nameValuePair "systemd-journald@${name}" {
+        overrideStrategy = "asDropin";
+        restartTriggers = [
+          config.environment.etc."systemd/journald@${name}.conf".source
+        ];
+      }
+    ) cfg.namespaces;
   };
 }
