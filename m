From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-synapse: correct trusted_third_party_id_servers default the servers are equivalent and synchronized, but Riot defaults to use vector.im Source: https://github.com/matrix-org/synapse/blob/v0.99.3/docs/sample_config.yaml#L701
Date: Fri, 19 Apr 2019 10:25:57 +0000
Message-ID: <59880.patch.34aa25b8dc8e@nixpkgs.nixlore.dev>
In-Reply-To: <59880@nixpkgs.nixlore.dev>
References: <59880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59880/commits/34aa25b8dc8e3299e7e5d8e3ad78d0a191d7ad80
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-synapse.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 5e465926b832..00c8e7408030 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -554,7 +554,10 @@ in {
       };
       trusted_third_party_id_servers = mkOption {
         type = types.listOf types.str;
-        default = ["matrix.org"];
+        default = [
+          "matrix.org"
+          "vector.im"
+        ];
         description = ''
           The list of identity servers trusted to verify third party identifiers by this server.
         '';
