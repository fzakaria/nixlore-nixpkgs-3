From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/fail2ban: allow lists in filters
Date: Tue, 22 Dec 2026 11:32:47 +0000
Message-ID: <605958.patch.3534e0341519@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958/commits/3534e03415199f00c5fd405722255cdd3ed79f38
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 14 +++++++++++---
 nixos/tests/fail2ban.nix                     | 14 ++++++++++++++
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index bf7109b8b2ee..e8f4337c4f88 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -9,8 +9,16 @@ let
 
   settingsFormat = pkgs.formats.keyValue { };
 
+  mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+
   configFormat = pkgs.formats.ini {
-    mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+    inherit mkKeyValue;
+  };
+
+  filterFormat = pkgs.formats.ini {
+    inherit mkKeyValue;
+    # Filters parse indented continuation lines as list elements
+    listToValue = lib.concatMapStringsSep "\n  " (lib.generators.mkValueStringDefault { });
   };
 
   mkJailConfig =
@@ -24,7 +32,7 @@ let
   mkFilter =
     name: attrs:
     lib.nameValuePair "fail2ban/filter.d/${name}.conf" {
-      source = configFormat.generate "filter.d/${name}.conf" attrs.filter;
+      source = filterFormat.generate "filter.d/${name}.conf" attrs.filter;
     };
 
   fail2banConf = configFormat.generate "fail2ban.local" cfg.daemonSettings;
@@ -297,7 +305,7 @@ in
                     };
 
                     filter = lib.mkOption {
-                      type = nullOr (either str configFormat.type);
+                      type = nullOr (either str filterFormat.type);
 
                       default = null;
                       description = "Content of the filter used for this jail.";
diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 891c936f7087..ec5734e9870c 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -10,6 +10,15 @@
       jails = {
         # A jail whose name and filter do _not_ match
         custom-dropbear.filter = "dropbear";
+        # A jail whose filter contains a list value
+        custom-list.filter = {
+          Definition = {
+            failregex = [
+              "^.*custom auth failure 1 from <HOST>$"
+              "^.*custom auth failure 2 from <HOST>$"
+            ];
+          };
+        };
       };
     };
     services.openssh.enable = true;
@@ -80,5 +89,10 @@
     machine.succeed("fail2ban-client status custom-dropbear")
     regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
     t.assertIn("[0]:", regexes)
+
+    # Verify that filters with list values get serialized correctly
+    regexes = machine.succeed("fail2ban-client get custom-list failregex")
+    t.assertIn("|- [0]: ^.*custom auth failure 1 from <HOST>$", regexes)
+    t.assertIn("`- [1]: ^.*custom auth failure 2 from <HOST>$", regexes)
   '';
 }
