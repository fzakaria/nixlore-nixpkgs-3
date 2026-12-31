From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/zitadel: adapt to zitadel 4
Date: Thu, 31 Dec 2026 20:53:40 +0000
Message-ID: <609953.patch.00263b16be41@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/00263b16be41ff2a8a140904c0e85288c3b63674
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205340.Mi7Xs4sTus8LRgDctoCHeTjTuwSlzWDHeUy4n0qGWHA@z>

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
