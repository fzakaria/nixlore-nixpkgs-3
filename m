From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add assertion for home parameter
Date: Tue, 03 Mar 2020 14:47:07 +0000
Message-ID: <81623.patch.ae5a16d89865@nixpkgs.nixlore.dev>
In-Reply-To: <81623@nixpkgs.nixlore.dev>
References: <81623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81623/commits/ae5a16d898658caa0a9d2d5e980d70231c9905da
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 1b643bd3260a..25c91e302fc7 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -344,6 +344,10 @@ in {
             && !(acfg.adminpass != null && acfg.adminpassFile != null));
           message = "Please specify exactly one of adminpass or adminpassFile";
         }
+        { assertion = ((hasPrefix "/home" cfg.home) || (hasPrefix "/run/user" cfg.home) || (hasPrefix "/root" cfg.home));
+          message = "/home, /run/user or /root can't be used by nextcloud as home";
+          # because phpfpm-nextcloud.service has ProtectHome set to true (see https://github.com/NixOS/nixpkgs/pull/81623)
+        }
       ];
 
       warnings = let
