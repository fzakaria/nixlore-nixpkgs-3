From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/fail2ban: fix string-valued jail filters
Date: Tue, 22 Dec 2026 11:32:46 +0000
Message-ID: <605958.patch.a145d1f08970@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958/commits/a145d1f08970d18b4ef0682d2c7c4b5d9b907c2e
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix |  2 +-
 nixos/tests/fail2ban.nix                     | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 0d4ebc3dd956..bf7109b8b2ee 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -17,7 +17,7 @@ let
     name: attrs:
     lib.optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; }
     // lib.optionalAttrs (attrs.filter != null) {
-      filter = if (builtins.isString lib.filter) then lib.filter else name;
+      filter = if builtins.isString attrs.filter then attrs.filter else name;
     }
     // attrs.settings;
 
diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 2e2accb04e88..891c936f7087 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -6,6 +6,11 @@
     services.fail2ban = {
       enable = true;
       bantime-increment.enable = true;
+
+      jails = {
+        # A jail whose name and filter do _not_ match
+        custom-dropbear.filter = "dropbear";
+      };
     };
     services.openssh.enable = true;
     networking.nftables.enable = true;
@@ -70,5 +75,10 @@
     machine.fail("systemctl --quiet is-active fail2ban.service")
     machine.succeed("fail2ban-client ping")
     machine.succeed("systemctl --quiet is-active fail2ban.service")
+
+    # Verify that jails referencing a filter by string name load properly
+    machine.succeed("fail2ban-client status custom-dropbear")
+    regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
+    t.assertIn("[0]:", regexes)
   '';
 }
