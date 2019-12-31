From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: override for importlib-metadata
Date: Tue, 31 Dec 2019 15:19:21 +0000
Message-ID: <76742.patch.071618c55f35@nixpkgs.nixlore.dev>
In-Reply-To: <76742@nixpkgs.nixlore.dev>
References: <76742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76742/commits/071618c55f357ff16a701ad85e5bb66a9c1c0e1e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 392f1f510cc2..bec4385bd39a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -59,6 +59,9 @@ let
     (mkOverride "colorlog" "4.0.2"
       "3cf31b25cbc8f86ec01fef582ef3b840950dea414084ed19ab922c8b493f9b42")
 
+    (mkOverride "importlib-metadata" "0.23"
+      "09mdqdfv5rdrwz80jh9m379gxmvk2vhjfz0fg53hid00icvxf65a")
+
     # required by aioesphomeapi
     (self: super: {
       protobuf = super.protobuf.override {
