From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/geoclue2: configure the ip source added in geoclue 2.8
Date: Mon, 14 Dec 2026 17:40:01 +0000
Message-ID: <602405.patch.a8982c7d3eea@nixpkgs.nixlore.dev>
In-Reply-To: <602405@nixpkgs.nixlore.dev>
References: <602405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602405/commits/a8982c7d3eead8b3dd6e42898690f29eac626c90
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214174001.OsGiOiHantM4Hxj8rREqUMcvcjaBw24HUTBHldFzKeY@z>

geoclue 2.8 moved GeoIP lookup into a separate [ip] source whose
`method` setting has no default. Because the module writes no [ip]
section, geoclue disables that source.
---
 nixos/modules/services/desktops/geoclue2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e44816cf2542..49c5826bee3a 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -356,6 +356,10 @@ in
         static-source = {
           enable = cfg.enableStatic;
         };
+        ip = {
+          enable = !cfg.enableStatic;
+          method = "ichnaea";
+        };
       }
       // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
     );
