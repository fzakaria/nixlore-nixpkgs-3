From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/zitadel: adapt to zitadel 4
Date: Mon, 14 Dec 2026 23:16:04 +0000
Message-ID: <602551.patch.3183ddaf0a80@nixpkgs.nixlore.dev>
In-Reply-To: <602551@nixpkgs.nixlore.dev>
References: <602551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602551/commits/3183ddaf0a805f9dde13376f34c20e16ea88cf40
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214231604.lbXBX4yFufhCeHupjk1MuB57YW1_daWlPHI2Ahgc-zA@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/web-apps/zitadel.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index f936c11ecd13..178f27346766 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -131,7 +131,7 @@ in
               CertPath = "/path/to/cert.pem";
               KeyPath = "/path/to/cert.key";
             };
-            Database.cockroach.Host = "db.example.com";
+            Database.postgres.Host = "db.example.com";
           };
         '';
         description = ''
@@ -200,6 +200,16 @@ in
       }
     ];
 
+    # Since 4.0.0, new instances use Login V2 by default, which is a separate
+    # application that is not packaged. Keep them on the Login V1 that is
+    # built into the zitadel binary. This only affects instances created after
+    # it is set.
+    services.zitadel.settings.DefaultInstance.Features.LoginV2.Required = lib.mkDefault false;
+
+    # Since 4.0.0, ZITADEL sends anonymized usage data to zitadel.com by
+    # default.
+    services.zitadel.settings.ServicePing.Enabled = lib.mkDefault false;
+
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.Port ];
 
     systemd.services.zitadel = {
