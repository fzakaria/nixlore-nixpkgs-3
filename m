From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wallabag: serve assets
Date: Tue, 29 Jan 2019 01:41:42 +0000
Message-ID: <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
In-Reply-To: <54863@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863/commits/1ca9d06e41773fd9ecc570a022c87f8a469535dc
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wallabag.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/wallabag.nix b/nixos/modules/services/web-apps/wallabag.nix
index 2c1a9b2d4355..4ed04c367878 100644
--- a/nixos/modules/services/web-apps/wallabag.nix
+++ b/nixos/modules/services/web-apps/wallabag.nix
@@ -118,6 +118,8 @@ in {
         '';
       };
 
+      locations."/assets".root = "${cfg.dataDir}/web";
+
       locations."~ ^/app\\.php(/|$)" = {
         extraConfig = ''
           fastcgi_pass unix:${phpfpmSocketName};
