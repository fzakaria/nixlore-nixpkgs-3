From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mosquitto: default to ipv6 (also listens on ipv4)
Date: Wed, 12 Sep 2018 12:44:53 +0000
Message-ID: <46572.patch.806d0e788eba@nixpkgs.nixlore.dev>
In-Reply-To: <46572@nixpkgs.nixlore.dev>
References: <46572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46572/commits/806d0e788eba783f2524157c1dc84a3686be236d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mosquitto.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 332dc541345e..2ea207a69a7a 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -48,8 +48,8 @@ in
       enable = mkEnableOption "Enable the MQTT Mosquitto broker.";
 
       host = mkOption {
-        default = "127.0.0.1";
-        example = "0.0.0.0";
+        default = "::1";
+        example = "::";
         type = types.string;
         description = ''
           Host to listen on without SSL.
@@ -87,7 +87,7 @@ in
         };
 
         host = mkOption {
-          default = "0.0.0.0";
+          default = "::";
           example = "localhost";
           type = types.string;
           description = ''
