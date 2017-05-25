From: "Tom Doggett" <nocoolnametom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc module: Fix error with bitlbee channel closing tag missing a newline.
Date: Thu, 25 May 2017 05:17:59 +0000
Message-ID: <26081.patch.2505203d7beb@nixpkgs.nixlore.dev>
In-Reply-To: <26081@nixpkgs.nixlore.dev>
References: <26081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26081/commits/2505203d7beb660853f11c0b6d1835797c73de80
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index 194f8647567a..2b9867ade10d 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -53,7 +53,8 @@ let
                   Server = ${net.server} ${lib.optionalString net.useSSL "+"}${toString net.port} ${net.password}
                   ${concatMapStrings (c: "<Chan #${c}>\n</Chan>\n") net.channels}
                   ${lib.optionalString net.hasBitlbeeControlChannel ''
-                    <Chan &bitlbee></Chan>
+                    <Chan &bitlbee>
+                    </Chan>
                   ''}
                   ${net.extraConf}
               </Network>
