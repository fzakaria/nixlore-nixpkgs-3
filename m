From: "Marcello Sylvester Bauer" <sylv@sylv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: add fqdn to /etc/hosts
Date: Sun, 27 Oct 2019 11:03:09 +0000
Message-ID: <72077.patch.9a3f6263ffcc@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077/commits/9a3f6263ffcc413c0200727156116ad54b9b8a94
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcello Sylvester Bauer <sylv@sylv.io>
---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index a89667ea221c..a4bacf19a38b 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -164,7 +164,7 @@ in
     networking.hosts = {
       "127.0.0.1" = [ "localhost" ];
     } // optionalAttrs (cfg.hostName != "") {
-      "127.0.1.1" = [ cfg.hostName ];
+      "127.0.1.1" = (lib.optional (cfg.domain != null) "${cfg.hostName}.${cfg.domain}") ++ [ cfg.hostName ];
     } // optionalAttrs cfg.enableIPv6 {
       "::1" = [ "localhost" ];
     };
