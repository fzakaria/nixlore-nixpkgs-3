From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fail2ban: restart on custom filter changes
Date: Tue, 22 Dec 2026 11:32:48 +0000
Message-ID: <605958.patch.a513c39b544a@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958/commits/a513c39b544a80727b0bafefbd49dd2761106894
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 11 +++++++----
 nixos/tests/fail2ban.nix                     |  8 ++++++++
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index e8f4337c4f88..a8a158b8e89c 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -40,6 +40,10 @@ let
   strJails = lib.filterAttrs (_: builtins.isString) cfg.jails;
   attrsJails = lib.filterAttrs (_: builtins.isAttrs) cfg.jails;
 
+  filters = lib.mapAttrs' mkFilter (
+    lib.filterAttrs (_: v: v.filter != null && !builtins.isString v.filter) attrsJails
+  );
+
   jailConf =
     let
       configFile = configFormat.generate "jail.local" (
@@ -375,9 +379,7 @@ in
       "fail2ban/action.d".source = "${cfg.package}/etc/fail2ban/action.d/*.conf";
       "fail2ban/filter.d".source = "${cfg.package}/etc/fail2ban/filter.d/*.conf";
     }
-    // (lib.mapAttrs' mkFilter (
-      lib.filterAttrs (_: v: v.filter != null && !builtins.isString v.filter) attrsJails
-    ));
+    // filters;
 
     systemd.packages = [ cfg.package ];
     systemd.services.fail2ban = {
@@ -388,7 +390,8 @@ in
         fail2banConf
         jailConf
         pathsConf
-      ];
+      ]
+      ++ lib.mapAttrsToList (_: v: v.source) filters;
 
       path = [
         cfg.package
diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index ec5734e9870c..76333a4fbbe5 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -94,5 +94,13 @@
     regexes = machine.succeed("fail2ban-client get custom-list failregex")
     t.assertIn("|- [0]: ^.*custom auth failure 1 from <HOST>$", regexes)
     t.assertIn("`- [1]: ^.*custom auth failure 2 from <HOST>$", regexes)
+
+    # Verify that custom filters are included in fail2ban.service restartTriggers
+    triggers_file = machine.succeed(
+        "systemctl cat fail2ban.service | sed -n 's/^X-Restart-Triggers=//p'"
+    ).strip()
+    triggers = machine.succeed(f"cat {triggers_file}")
+    custom_filter = machine.succeed("readlink -f /etc/fail2ban/filter.d/custom-list.conf").strip()
+    t.assertIn(custom_filter, triggers)
   '';
 }
