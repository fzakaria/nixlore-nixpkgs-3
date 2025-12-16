From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] nixos/selfoss: fix nginx config
Date: Tue, 16 Dec 2025 21:41:52 +0000
Message-ID: <471466.patch.e8069b09d350@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/e8069b09d350b69538b0075b4225819da2968e11
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `\\ (gif|jpg|png)` doesn't make much sense, I'm pretty sure it's
just a typo and should've been `.ext`.
---
 nixos/modules/services/web-apps/selfoss.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 2b8ab4663b84..893c10932166 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -251,7 +251,7 @@ in
       virtualHosts.${cfg.nginx.virtualHost} = {
         root = dataDir;
         locations = {
-          "~* \\ (gif|jpg|png)".extraConfig = ''
+          "~* \\.(gif|jpg|png)$".extraConfig = ''
             expires 30d;
           '';
           "~ ^/(favicons|thumbnails)/.*$".tryFiles = "$uri /data/$uri";
@@ -262,7 +262,7 @@ in
             index = "index.php";
             tryFiles = "$uri /public/$uri /index.php$is_args$args";
           };
-          "~ \\.php$".extraConfig = ''
+          "~ ^/.*\\.php$".extraConfig = ''
             fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
             fastcgi_index index.php;
             include ${config.services.nginx.package}/conf/fastcgi.conf;
