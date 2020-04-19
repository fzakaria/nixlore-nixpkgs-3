From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/tests/common/acme: enable Pebble strict mode
Date: Sun, 19 Apr 2020 22:28:47 +0000
Message-ID: <85584.patch.b0d26e9d67a1@nixpkgs.nixlore.dev>
In-Reply-To: <85584@nixpkgs.nixlore.dev>
References: <85584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85584/commits/b0d26e9d67a12e2a5a299683d7c672656ca2ec69
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets us get early warning about any bugs or backwards-compatibility
hazards in lego.

Pebble will default to this in the future, but doesn't currently;
see https://github.com/letsencrypt/pebble/blob/v2.3.0/README.md#strict-mode.

(cherry picked from commit e6d5e83cf10f8d6d900c53f8b29399e3619434c7)
---
 nixos/tests/common/letsencrypt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/common/letsencrypt/default.nix b/nixos/tests/common/letsencrypt/default.nix
index 110a2520971d..390f9259c1bd 100644
--- a/nixos/tests/common/letsencrypt/default.nix
+++ b/nixos/tests/common/letsencrypt/default.nix
@@ -76,6 +76,7 @@ let
     httpPort = 80;
     tlsPort = 443;
     ocspResponderURL = "http://0.0.0.0:4002";
+    strict = true;
   };
 
   pebbleConfFile = pkgs.writeText "pebble.conf" (builtins.toJSON pebbleConf);
