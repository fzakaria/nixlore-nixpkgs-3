From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: restore proxy_http_version 1.1 in nginx proxy settings
Date: Fri, 25 Dec 2026 23:41:24 +0000
Message-ID: <607447.patch.ac87a975f87f@nixpkgs.nixlore.dev>
In-Reply-To: <607447@nixpkgs.nixlore.dev>
References: <607447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607447/commits/ac87a975f87f72450f6b9b08525abce8ef25df73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity (Gemini)
(cherry picked from commit 04798ddc6bdd84c26587b32bf4ae5564c1c0355d)
---
 nixos/modules/services/video/frigate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 86f9123dbff4..48b2a0994e76 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -132,6 +132,7 @@ let
     client_body_buffer_size 128k;
     proxy_next_upstream error timeout invalid_header http_500 http_502 http_503; ## Timeout if the real server is dead.
     proxy_redirect  http://  $scheme://;
+    proxy_http_version 1.1;
     proxy_cache_bypass $cookie_session;
     proxy_no_cache $cookie_session;
     proxy_buffers 64 256k;
