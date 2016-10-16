From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: Pass required --report-stats opt
Date: Sun, 16 Oct 2016 08:10:42 +0000
Message-ID: <19591.patch.443d83394782@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591/commits/443d83394782c108e1c0d8ddf44c0b11dd180770
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-synapse.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 4145f8fa957a..b5be7f95c69c 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -561,7 +561,11 @@ in {
           mkdir -p /var/lib/matrix-synapse
           chmod 700 /var/lib/matrix-synapse
           chown -R matrix-synapse:matrix-synapse /var/lib/matrix-synapse
-          ${cfg.package}/bin/homeserver --config-path ${configFile} --keys-directory /var/lib/matrix-synapse/ --generate-keys
+          ${cfg.package}/bin/homeserver \
+            --config-path ${configFile} \
+            --keys-directory /var/lib/matrix-synapse/ \
+            --generate-keys \
+            --report-stats ${if cfg.report_stats then "yes" else "no"}
         fi
       '';
       serviceConfig = {
