From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/tests/common/acme: enable Pebble strict mode
Date: Sat, 18 Apr 2020 17:49:14 +0000
Message-ID: <85503.patch.e6d5e83cf10f@nixpkgs.nixlore.dev>
In-Reply-To: <85503@nixpkgs.nixlore.dev>
References: <85503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85503/commits/e6d5e83cf10f8d6d900c53f8b29399e3619434c7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets us get early warning about any bugs or backwards-compatibility
hazards in lego.

Pebble will default to this in the future, but doesn't currently;
see https://github.com/letsencrypt/pebble/blob/v2.3.0/README.md#strict-mode.
---
 nixos/tests/common/acme/server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
index 1d6c2cc9d30a..36c1a477392c 100644
--- a/nixos/tests/common/acme/server/default.nix
+++ b/nixos/tests/common/acme/server/default.nix
@@ -76,6 +76,7 @@ let
     httpPort = 80;
     tlsPort = 443;
     ocspResponderURL = "http://0.0.0.0:4002";
+    strict = true;
   };
 
   pebbleConfFile = pkgs.writeText "pebble.conf" (builtins.toJSON pebbleConf);
