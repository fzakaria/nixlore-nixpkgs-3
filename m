From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix service: try to downgrade schema
Date: Thu, 23 Feb 2017 18:03:15 +0000
Message-ID: <23117.patch.ff17ac53c3b3@nixpkgs.nixlore.dev>
In-Reply-To: <23117@nixpkgs.nixlore.dev>
References: <23117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23117/commits/ff17ac53c3b3935bb535913d6127dec0243e57e3
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 7101cadfeed2..af9d54613cd0 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -369,6 +369,25 @@ in
 
         unitConfig.RequiresMountsFor = "/nix/store";
 
+        preStart = ''
+          # Check that we can read the schema
+          if nix-store --query --hash ${nix} 2>&1 | grep -q 'current Nix store schema is version'; then
+            # Try to downgrade
+            /nix/var/nix/gcroots/nix-daemon/bin/nix-store --dump-db > /nix/var/nix/db.dump
+            mv /nix/var/nix/db /nix/var/nix/db.old
+            if ! cat /nix/var/nix/db.dump | ${nix}/bin/nix-store --load-db; then
+              rm -rf /nix/var/nix/db
+              mv /nix/var/nix/db.old /nix/var/nix/db
+              rm /nix/var/nix/db.dump
+              echo "Failed to downgrade database schema" >&2
+              exit 1
+            fi
+            rm /nix/var/nix/db.dump
+            rm -rf /nix/var/nix/db.old
+          fi
+          ln -sfn ${nix} /nix/var/nix/gcroots/nix-daemon
+        '';
+
         serviceConfig =
           { Nice = cfg.daemonNiceLevel;
             IOSchedulingPriority = cfg.daemonIONiceLevel;
