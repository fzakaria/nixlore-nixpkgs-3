From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: fix nginx upstream references
Date: Wed, 16 Dec 2026 23:13:26 +0000
Message-ID: <603446.patch.8496476c9487@nixpkgs.nixlore.dev>
In-Reply-To: <603446@nixpkgs.nixlore.dev>
References: <603446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603446/commits/8496476c9487ee60fdbb9c6969cab455bb32ca9d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index d96424ed280f..236bb31b842f 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -746,7 +746,7 @@ in
         map "$proxy_host:$http_upgrade" $frigate_forward_upgrade {
             volatile;
             default "";
-            "~*^(mqtt_ws|jsmpeg|go2rtc):websocket$" "websocket";
+            "~*^frigate-(mqtt-ws|jsmpeg|go2rtc):websocket$" "websocket";
         }
         # An empty Connection header keeps upstream connections reusable
         map $frigate_forward_upgrade $frigate_forward_connection {
