From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removed unnecessary mkIf
Date: Tue, 05 Nov 2013 07:52:33 +0000
Message-ID: <1172.patch.80633828677c@nixpkgs.nixlore.dev>
In-Reply-To: <1172@nixpkgs.nixlore.dev>
References: <1172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1172/commits/80633828677cd3762709a097964ca25bab10babc
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole block is already wrapped in cfg.enable and this breaks some things.
---
 nixos/modules/services/search/elasticsearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 9d345e30361e..b3d934862abf 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -91,7 +91,7 @@ in {
         target = "elasticsearch/logging.yml"; }
     ];
 
-    systemd.services.elasticsearch = mkIf cfg.enable {
+    systemd.services.elasticsearch = {
       description = "Elasticsearch daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network-interfaces.target" ];
