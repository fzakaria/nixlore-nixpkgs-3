From: "David Smith" <shmish111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] elasticsearch-curator: don't need to add enable to elasticsearch-curator service
Date: Thu, 02 Aug 2018 08:28:42 +0000
Message-ID: <44340.patch.2ec33f527b60@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340/commits/2ec33f527b604ae438e34fc598d85c50d88e4a61
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/elasticsearch-curator.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/search/elasticsearch-curator.nix b/nixos/modules/services/search/elasticsearch-curator.nix
index c694f812caf6..63ffe10d21f0 100644
--- a/nixos/modules/services/search/elasticsearch-curator.nix
+++ b/nixos/modules/services/search/elasticsearch-curator.nix
@@ -84,7 +84,6 @@ in {
   config = mkIf cfg.enable {
 
     systemd.services.elasticsearch-curator = {
-      enable = cfg.enable;
       startAt = cfg.interval;
       serviceConfig = {
         ExecStart = ''${pkgs.python36Packages.elasticsearch-curator}/bin/curator --config ${curatorConfig} ${curatorAction}'';
