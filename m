From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] apache-kafka module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:43 +0000
Message-ID: <18526.patch.f6b6b30d32ea@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/f6b6b30d32eaff9f5da814a3fa6843501b599e8b
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/apache-kafka.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
index 88ce8b5a23fc..2354e75c4519 100644
--- a/nixos/modules/services/misc/apache-kafka.nix
+++ b/nixos/modules/services/misc/apache-kafka.nix
@@ -30,11 +30,7 @@ let
 in {
 
   options.services.apache-kafka = {
-    enable = mkOption {
-      description = "Whether to enable Apache Kafka.";
-      default = false;
-      type = types.bool;
-    };
+    enable = mkEnableOption "Apache Kafka";
 
     brokerId = mkOption {
       description = "Broker ID.";
