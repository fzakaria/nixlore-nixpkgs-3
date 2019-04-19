From: =?utf-8?q?Jonas_Sch=C3=BCrmann?= <jonasschuermann@aol.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synpase: Fix default identity server
Date: Fri, 19 Apr 2019 08:42:31 +0000
Message-ID: <59875.patch.116724394cf0@nixpkgs.nixlore.dev>
In-Reply-To: <59875@nixpkgs.nixlore.dev>
References: <59875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59875/commits/116724394cf024e39f6199aeaf9ff8a858da7462
X-GitHub-Login: MazeChaZer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The identity server hosted by the matrix.org-team is available under vector.im.
---
 nixos/modules/services/misc/matrix-synapse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 5e465926b832..604be1395a8c 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -554,7 +554,7 @@ in {
       };
       trusted_third_party_id_servers = mkOption {
         type = types.listOf types.str;
-        default = ["matrix.org"];
+        default = ["vector.im"];
         description = ''
           The list of identity servers trusted to verify third party identifiers by this server.
         '';
