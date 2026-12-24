From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: address gixy lints
Date: Thu, 24 Dec 2026 09:01:56 +0000
Message-ID: <606821.patch.b207d359b1f8@nixpkgs.nixlore.dev>
In-Reply-To: <606821@nixpkgs.nixlore.dev>
References: <606821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606821/commits/b207d359b1f8ba325b324d6a1b61e50ba108a991
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://gixy.io/plugins/low_keepalive_requests/
---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index f6141e22d5c4..67b7440fc055 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -174,7 +174,6 @@ in
         extraConfig = # nginx
           ''
             # disable in case it was configured on a higher level
-            keepalive_timeout 0;
             proxy_buffering off;
           '';
       };
