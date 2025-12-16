From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixos/pretalx: fix content-disposition filename header in nginx config
Date: Tue, 16 Dec 2025 21:41:46 +0000
Message-ID: <471466.patch.88428522b029@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/88428522b02912b15c609383c9bc229b95b35264
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The filename is currently an empty string, as there are no variables
defined in the location.
---
 nixos/modules/services/web-apps/pretalx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index 53990f88bea5..f70c3d99d537 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -374,7 +374,7 @@ in
               alias = "${cfg.settings.filesystem.data}/media/";
               extraConfig = ''
                 access_log off;
-                more_set_headers 'Content-Disposition: attachment; filename="$1"';
+                more_set_headers 'Content-Disposition: attachment';
                 expires 7d;
                 types {
                   # prevent xss through file uploads
