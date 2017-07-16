From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wireguard: do not use '' quotes unnecessarily
Date: Sun, 16 Jul 2017 20:23:27 +0000
Message-ID: <27433.patch.0a286ad3e6b1@nixpkgs.nixlore.dev>
In-Reply-To: <27433@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433/commits/0a286ad3e6b14013ecc56f8d8085a10e1f87f7da
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index edca5eb7fcab..f63900fb908f 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -184,11 +184,11 @@ let
           ExecStart = flatten([
             values.preSetup
 
-            ''-${ipCommand} link del dev "${name}"''
-            ''${ipCommand} link add dev ${name} type wireguard''
+            "-${ipCommand} link del dev ${name}"
+            "${ipCommand} link add dev ${name} type wireguard"
 
             (map (ip:
-            ''${ipCommand} address add ${ip} dev ${name}''
+            "${ipCommand} address add ${ip} dev ${name}"
             ) values.ips)
 
             ("${wgCommand} set ${name} private-key ${privKey}" +
@@ -214,7 +214,7 @@ let
             values.postSetup
           ]);
           ExecStop = flatten([
-            ''${ipCommand} link del dev "${name}"''
+            "${ipCommand} link del dev ${name}"
             values.postShutdown
           ]);
         };
