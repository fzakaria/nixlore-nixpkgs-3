From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "matrix-synapse: Pass required --report-stats opt"
Date: Tue, 18 Oct 2016 21:59:27 +0000
Message-ID: <19664.patch.2e0d0af1c8a9@nixpkgs.nixlore.dev>
In-Reply-To: <19664@nixpkgs.nixlore.dev>
References: <19664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19664/commits/2e0d0af1c8a91eba1f52e6e163b3d30ef4938fad
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-synapse.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index b5be7f95c69c..4145f8fa957a 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -561,11 +561,7 @@ in {
           mkdir -p /var/lib/matrix-synapse
           chmod 700 /var/lib/matrix-synapse
           chown -R matrix-synapse:matrix-synapse /var/lib/matrix-synapse
-          ${cfg.package}/bin/homeserver \
-            --config-path ${configFile} \
-            --keys-directory /var/lib/matrix-synapse/ \
-            --generate-keys \
-            --report-stats ${if cfg.report_stats then "yes" else "no"}
+          ${cfg.package}/bin/homeserver --config-path ${configFile} --keys-directory /var/lib/matrix-synapse/ --generate-keys
         fi
       '';
       serviceConfig = {
