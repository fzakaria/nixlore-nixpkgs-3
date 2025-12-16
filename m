From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nixos/roundcube: fix unanchored regex in nginx config
Date: Tue, 16 Dec 2025 21:41:48 +0000
Message-ID: <471466.patch.827127f3cafe@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/827127f3cafec592a6b5770461dc1f94a5f42bef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/roundcube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 8cd2a1d723d2..c45ee86647e8 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -192,7 +192,7 @@ in
               add_header Cache-Control 'public, max-age=604800, must-revalidate';
             '';
           };
-          locations."~* \\.php(/|$)" = {
+          locations."~* ^.*\\.php(/|$)" = {
             priority = 3130;
             extraConfig = ''
               fastcgi_pass unix:${fpm.socket};
