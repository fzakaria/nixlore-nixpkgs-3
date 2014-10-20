From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Let systemd units define their documentation
Date: Mon, 20 Oct 2014 11:35:04 +0000
Message-ID: <4601.patch.46611bc1aad3@nixpkgs.nixlore.dev>
In-Reply-To: <4601@nixpkgs.nixlore.dev>
References: <4601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4601/commits/46611bc1aad39c32cb0c41ecf912e080e2792a2b
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd units can define their documentation through the "Documentation"
option. From systemd.unit(5):

  Documentation=
   A space-separated list of URIs referencing documentation for this unit
   or its configuration. Accepted are only URIs of the types "http://",
   "https://", "file:", "info:", "man:". For more information about the
   syntax of these URIs, see uri(7). The URIs should be listed in order
   of relevance, starting with the most relevant. It is a good idea to
   first reference documentation that explains what the unit's purpose
   is, followed by how it is configured, followed by any other related
   documentation. This option may be specified more than once, in which
   case the specified list of URIs is merged. If the empty string is
   assigned to this option, the list is reset and all prior assignments
   will have no effect.
---
 .../modules/system/boot/systemd-unit-options.nix  | 15 +++++++++++++++
 nixos/modules/system/boot/systemd.nix             |  2 ++
 2 files changed, 17 insertions(+)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 07f3cb9e952c..6a2972a34dc6 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -78,6 +78,21 @@ in rec {
       description = "Description of this unit used in systemd messages and progress indicators.";
     };
 
+    documentation = mkOption {
+      default = [];
+      type = types.listOf types.str;
+      description = ''
+        A list of URIs referencing documentation for this unit or its
+        configuration. Accepted are only URIs of the types "http://",
+        "https://", "file:", "info:", "man:". For more information
+        about the syntax of these URIs, see uri(7). The URIs should be
+        listed in order of relevance, starting with the most relevant.
+        It is a good idea to first reference documentation that
+        explains what the unit's purpose is, followed by how it is
+        configured, followed by any other related documentation.
+      '';
+    };
+
     requires = mkOption {
       default = [];
       type = types.listOf types.str;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d0fe69c15dd5..dd0ed86aa9c4 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -209,6 +209,8 @@ let
           { Conflicts = toString config.conflicts; }
         // optionalAttrs (config.restartTriggers != [])
           { X-Restart-Triggers = toString config.restartTriggers; }
+        // optionalAttrs (config.documentation != [])
+          { Documentation = toString config.documentation; }
         // optionalAttrs (config.description != "") {
           Description = config.description;
         };
