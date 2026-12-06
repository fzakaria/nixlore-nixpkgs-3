From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ups: escape passwords in NUT configuration
Date: Sun, 06 Dec 2026 03:25:38 +0000
Message-ID: <598186.patch.ef27d91a8577@nixpkgs.nixlore.dev>
In-Reply-To: <598186@nixpkgs.nixlore.dev>
References: <598186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598186/commits/ef27d91a85770f5b90fb6c0085bfe8fed6456a4d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unescaped double quote ends the password early in both upsd.users
and upsmon.conf. When both endpoints use this module, authentication
can still succeed because both read the same shortened password.

However, upsmon treats the rest of the password as the role in the
MONITOR line, so a primary can start as a secondary and never signal
forced shutdown.

Escape quotes, backslashes and hashes inside quoted passwords.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 nixos/modules/services/monitoring/ups.nix | 37 ++++++++++++++---------
 nixos/tests/ups.nix                       | 10 ++++--
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 6995c9fe03d9..90cce5ae9ee2 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -75,18 +75,27 @@ let
 
   installSecrets =
     source: target: owner: secrets:
-    pkgs.writeShellScript "installSecrets.sh" ''
-      install -m0600 -o${owner} -D ${source} "${target}"
-      ${lib.concatLines (
-        lib.forEach secrets (name: ''
-          ${pkgs.replace-secret}/bin/replace-secret \
-            '@${name}@' \
-            "$CREDENTIALS_DIRECTORY/${name}" \
-            "${target}"
-        '')
-      )}
-      chmod u-w "${target}"
-    '';
+    pkgs.writeShellApplication {
+      name = "nut-install-secrets";
+      runtimeInputs = [
+        pkgs.coreutils
+        pkgs.gnused
+        pkgs.replace-secret
+      ];
+      text = ''
+        install -m0600 -o${owner} -D ${source} "${target}"
+        # Both templates quote passwords. Escape NUT's special characters inside
+        # those quotes so an embedded quote cannot shift the MONITOR fields.
+        # https://github.com/networkupstools/nut/blob/v2.8.5/docs/config-notes.txt#L68-L69
+        ${lib.concatLines (
+          lib.forEach secrets (name: ''
+            sed 's/[\\"#]/\\&/g' "$CREDENTIALS_DIRECTORY/${name}" |
+              replace-secret '@${name}@' /dev/stdin "${target}"
+          '')
+        )}
+        chmod u-w "${target}"
+      '';
+    };
 
   upsmonConf = nutFormat.generate "upsmon.conf" cfg.upsmon.settings;
 
@@ -607,7 +616,7 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "forking";
-          ExecStartPre = "${createUpsmonConf}";
+          ExecStartPre = lib.getExe createUpsmonConf;
           ExecStart = "${cfg.package}/sbin/upsmon -u ${cfg.upsmon.user}";
           ExecReload = "${cfg.package}/sbin/upsmon -c reload";
           LoadCredential = lib.mapAttrsToList (
@@ -633,7 +642,7 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "forking";
-          ExecStartPre = "${createUpsdUsers}";
+          ExecStartPre = lib.getExe createUpsdUsers;
           # TODO: replace 'root' by another username.
           ExecStart = "${cfg.package}/sbin/upsd -u root";
           ExecReload = "${cfg.package}/sbin/upsd -c reload";
diff --git a/nixos/tests/ups.nix b/nixos/tests/ups.nix
index ffe5f1ba0612..959b4ea468d1 100644
--- a/nixos/tests/ups.nix
+++ b/nixos/tests/ups.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 
 let
-  password = "test-password";
+  # Without escaping, upsd and upsmon both read only "test" as the password,
+  # so login succeeds. But upsmon reads the rest of the password as the
+  # MONITOR role and runs as a secondary instead of a primary.
+  password = ''test"password'';
 
   monitorSettings = pkgs: {
     POLLFREQ = 1;
@@ -87,9 +90,10 @@ in
         )
         standalone.succeed("test ! -e /run/ups-shutdown")
         standalone.succeed(
-            "upsrw -w -s 'ups.status=OB LB' -u primary -p ${password} test@localhost"
+            """upsrw -w -s 'ups.status=OB LB' -u primary -p ${lib.escapeShellArg password} test@localhost"""
         )
         standalone.wait_for_file("/run/ups-shutdown")
+        standalone.succeed("upsc test@localhost ups.status | grep -w FSD")
 
     with subtest("network UPS"):
         for unit in ["upsdrv.service", "upsd.service", "upsmon.service"]:
@@ -106,7 +110,7 @@ in
         client.succeed("test ! -e /run/ups-shutdown")
         server.succeed("test ! -e /run/ups-shutdown")
         client.succeed(
-            "upsrw -w -s 'ups.status=OB LB' -u primary -p ${password} test@server"
+            """upsrw -w -s 'ups.status=OB LB' -u primary -p ${lib.escapeShellArg password} test@server"""
         )
         client.wait_for_file("/run/ups-shutdown")
         server.wait_for_file("/run/ups-shutdown")
