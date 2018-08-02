From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] elasticsearch-curator: include the module in the module-list & fix bug
Date: Thu, 02 Aug 2018 08:28:44 +0000
Message-ID: <44340.patch.32200033a632@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340/commits/32200033a632c3eed1edab14b832297a1b2e0df6
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                           | 1 +
 nixos/modules/services/search/elasticsearch-curator.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2846afea8fbc..85440a8025c9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -623,6 +623,7 @@
   ./services/scheduling/fcron.nix
   ./services/scheduling/marathon.nix
   ./services/search/elasticsearch.nix
+  ./services/search/elasticsearch-curator.nix
   ./services/search/hound.nix
   ./services/search/kibana.nix
   ./services/search/solr.nix
diff --git a/nixos/modules/services/search/elasticsearch-curator.nix b/nixos/modules/services/search/elasticsearch-curator.nix
index 63ffe10d21f0..43785c392fee 100644
--- a/nixos/modules/services/search/elasticsearch-curator.nix
+++ b/nixos/modules/services/search/elasticsearch-curator.nix
@@ -12,7 +12,7 @@ let
         # not a Python "NoneType"
         client:
           hosts: ${builtins.toJSON cfg.hosts}
-          port: ${cfg.port}
+          port: ${toString cfg.port}
           url_prefix:
           use_ssl: False
           certificate:
