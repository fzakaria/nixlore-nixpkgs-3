From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix random failures of privacy test
Date: Sat, 17 Feb 2018 17:13:58 +0000
Message-ID: <35079.patch.edc4a1f3e7f8@nixpkgs.nixlore.dev>
In-Reply-To: <35079@nixpkgs.nixlore.dev>
References: <35079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35079/commits/edc4a1f3e7f846808d5dfb28e6c554dbb60201a5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index fa3dc0538729..bcdbad3bab0c 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -530,7 +530,7 @@ let
           $client->waitUntilSucceeds("ping -c 1 fd00:1234:5678:1::1");
 
           # Test address used is temporary
-          $client->succeed("! ip route get fd00:1234:5678:1::1 | grep -q ':[a-f0-9]*ff:fe[a-f0-9]*:'");
+          $client->waitUntilSucceeds("! ip route get fd00:1234:5678:1::1 | grep -q ':[a-f0-9]*ff:fe[a-f0-9]*:'");
         '';
     };
   };
