From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] wireguard: cannot use bashism in ExecStart
Date: Sun, 16 Jul 2017 20:23:28 +0000
Message-ID: <27433.patch.4b59eb92d105@nixpkgs.nixlore.dev>
In-Reply-To: <27433@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433/commits/4b59eb92d105599db93cc274298266ce7ef5f0b5
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index f63900fb908f..56f5b3bb1abd 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -170,7 +170,7 @@ let
   generateUnit = name: values:
     # exactly one way to specify the private key must be set
     assert (values.privateKey != null) != (values.privateKeyFile != null);
-    let privKey = if values.privateKeyFile != null then values.privateKeyFile else "<(echo ${values.privateKey})";
+    let privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
     in
     nameValuePair "wireguard-${name}"
       {
@@ -196,7 +196,7 @@ let
 
             (flatten (map (peer:
             assert (peer.presharedKeyFile == null) || (peer.presharedKey == null); # at most one of the two must be set
-            let psk = if peer.presharedKey != null then "<(echo ${peer.presharedKey})" else peer.presharedKeyFile;
+            let psk = if peer.presharedKey != null then pkgs.writeText "wg-psk" peer.presharedKey else peer.presharedKeyFile;
             in
             "${wgCommand} set ${name} peer ${peer.publicKey}" +
             optionalString (psk != null) " preshared-key ${psk}" +
