From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mosquitto: default to using system ca store
Date: Wed, 12 Sep 2018 12:44:54 +0000
Message-ID: <46572.patch.3445d97d9b4a@nixpkgs.nixlore.dev>
In-Reply-To: <46572@nixpkgs.nixlore.dev>
References: <46572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46572/commits/3445d97d9b4a40847689e9ab9504516638d8c928
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mosquitto.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 2ea207a69a7a..a39f9320a91f 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -70,7 +70,7 @@ in
 
         cafile = mkOption {
           type = types.nullOr types.path;
-          default = null;
+          default = "/etc/ssl/certs/ca-certificates.crt";
           description = "Path to PEM encoded CA certificates.";
         };
 
