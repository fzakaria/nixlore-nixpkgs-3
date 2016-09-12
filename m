From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] tox-bootstrapd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:24 +0000
Message-ID: <18526.patch.19e3e802095b@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/19e3e802095be76f7db66b8abe7a2e8544939322
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tox-bootstrapd.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/tox-bootstrapd.nix b/nixos/modules/services/networking/tox-bootstrapd.nix
index c1f945773e23..5e60299cb090 100644
--- a/nixos/modules/services/networking/tox-bootstrapd.nix
+++ b/nixos/modules/services/networking/tox-bootstrapd.nix
@@ -19,14 +19,7 @@ in
 {
   options =
     { services.toxBootstrapd =
-        { enable = mkOption {
-            type = types.bool;
-            default = false;
-            description =
-              ''
-                Whether to enable the Tox DHT bootstrap daemon.
-              '';
-          };
+        { enable = mkEnableOption "the Tox DHT bootstrap daemon";
 
           port = mkOption {
             type = types.int;
