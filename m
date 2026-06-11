From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/websurfx: fix missing options
Date: Thu, 11 Jun 2026 17:14:08 +0000
Message-ID: <530794.patch.db0a5a919ffe@nixpkgs.nixlore.dev>
In-Reply-To: <530794@nixpkgs.nixlore.dev>
References: <530794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530794/commits/db0a5a919ffec1895256739afe1b4eeaa4959505
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/websurfx.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
index fc43c8d33e8d..7ba534cfd547 100644
--- a/nixos/modules/services/web-apps/websurfx.nix
+++ b/nixos/modules/services/web-apps/websurfx.nix
@@ -75,6 +75,7 @@ in
       # Caching
       #redis_url = "redis://127.0.0.1:8082"; # The nixpkgs build doesn't have the redis-cache feature enabled
       cache_expiry_time = lib.mkDefault 600;
+      http_cache_expiry_time = lib.mkDefault 60;
 
       # Search Engines
       upstream_search_engines = {
@@ -85,8 +86,10 @@ in
         LibreX = lib.mkDefault false;
         Mojeek = lib.mkDefault false;
         Bing = lib.mkDefault false;
+        Qwant = lib.mkDefault false;
         Wikipedia = lib.mkDefault true;
         Yahoo = lib.mkDefault false;
+        SepiaSearch = lib.mkDefault false;
       };
 
       proxy = lib.mkDefault null;
