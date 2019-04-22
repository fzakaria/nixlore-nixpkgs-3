From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] nixos/matrix-synapse: correct trusted_third_party_id_servers default the servers are equivalent and synchronized, but Riot defaults to use vector.im Source: https://github.com/matrix-org/synapse/blob/v0.99.3/docs/sample_config.yaml#L701
Date: Mon, 22 Apr 2019 17:09:55 +0000
Message-ID: <60031.patch.988435107e00@nixpkgs.nixlore.dev>
In-Reply-To: <60031@nixpkgs.nixlore.dev>
References: <60031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60031/commits/988435107e0012adc3552d65afc2045b9df0b233
X-GitHub-Login: c0bw3b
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
