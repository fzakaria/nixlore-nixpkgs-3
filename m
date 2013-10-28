From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/graphite: graphite requires pidfile set for startup
Date: Mon, 28 Oct 2013 14:11:40 +0000
Message-ID: <1135.patch.0229f45cf328@nixpkgs.nixlore.dev>
In-Reply-To: <1135@nixpkgs.nixlore.dev>
References: <1135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1135/commits/0229f45cf3284a70ff1a7f30c750bbf5aea3b10d
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index 7fa3ab22b001..a4928963f70c 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -8,7 +8,7 @@ let
 
   dataDir = "/var/db/graphite";
   carbonOpts = name: with config.ids; ''
-    --nodaemon --syslog --prefix=${name} \
+    --nodaemon --syslog --prefix=${name} --pidfile /var/run/${name}.pid \
     --uid ${toString uids.graphite} --gid ${toString uids.graphite} ${name}
   '';
   carbonEnv = {
