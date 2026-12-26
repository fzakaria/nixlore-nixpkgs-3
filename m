From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/xray: migrate to the new Xray configuration schema
Date: Sat, 26 Dec 2026 22:26:34 +0000
Message-ID: <607797.patch.e5a3f5e147d0@nixpkgs.nixlore.dev>
In-Reply-To: <607797@nixpkgs.nixlore.dev>
References: <607797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607797/commits/e5a3f5e147d0622d007184bfc7471eddb3cd8479
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xray.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/xray.nix b/nixos/tests/xray.nix
index bc2652690780..baf796380f7c 100644
--- a/nixos/tests/xray.nix
+++ b/nixos/tests/xray.nix
@@ -24,14 +24,12 @@ let
       {
         tag = "vless_out";
         protocol = "vless";
-        settings.decryption = "none";
-        settings.vnext = [
-          {
-            address = "127.0.0.1";
-            port = 1081;
-            users = [ (xrayUser // { encryption = "none"; }) ];
-          }
-        ];
+        settings = {
+          address = "127.0.0.1";
+          port = 1081;
+          encryption = "none";
+          inherit (xrayUser) id;
+        };
       }
       {
         tag = "direct";
