From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] module sks-keyserver fix default hkpAddress value
Date: Thu, 20 Jul 2017 07:50:44 +0000
Message-ID: <27515.patch.c5a8a3cb8d8b@nixpkgs.nixlore.dev>
In-Reply-To: <27515@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515/commits/c5a8a3cb8d8b127157b907196d20d5a3472b2576
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
index d93293cecfd8..711f6a6796a6 100644
--- a/nixos/modules/services/security/sks.nix
+++ b/nixos/modules/services/security/sks.nix
@@ -28,7 +28,7 @@ in
       };
 
       hkpAddress = mkOption {
-        default = [ "127.0.0.1" "::" ];
+        default = [ "127.0.0.1" "::1" ];
         type = types.listOf types.str;
         description = "
           Wich ip addresses the sks-keyserver is listening on.
