From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tt-rss: Anchor feed-icon nginx location
Date: Mon, 28 Dec 2026 23:17:16 +0000
Message-ID: <608714.patch.12ab5ad97f43@nixpkgs.nixlore.dev>
In-Reply-To: <608714@nixpkgs.nixlore.dev>
References: <608714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608714/commits/12ab5ad97f43ce752ada40745983b2e1c4d22bf6
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes gixy warning
---
 nixos/modules/services/web-apps/tt-rss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 14b6665b9f4b..6f1ea561b5af 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -621,7 +621,7 @@ in
 
           # some clients might still access this old path directly, forward them to the API instead
           # e.g. https://apps.apple.com/de/app/tiny-reader-rss/id689519762 at version 2.2.0
-          locations."~* /feed-icons/(\\d+)\\.ico" = {
+          locations."~* ^/feed-icons/(\\d+)\\.ico" = {
             return = "302 /public.php?op=feed_icon&id=$1";
           };
 
