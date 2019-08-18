From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-synapse: use notify instead of simple
Date: Sun, 18 Aug 2019 07:46:10 +0000
Message-ID: <66814.patch.dac8fe9ceec9@nixpkgs.nixlore.dev>
In-Reply-To: <66814@nixpkgs.nixlore.dev>
References: <66814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66814/commits/dac8fe9ceec97d071f6257f19aaeb9ba9a4e86c4
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with 1.3.0, matrix-synapse supports notifying
systemd. Relevant PR: matrix-org/synapse#5732
---
 nixos/modules/services/misc/matrix-synapse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 00c8e7408030..3eb649b08a2f 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -684,7 +684,7 @@ in {
         fi
       '';
       serviceConfig = {
-        Type = "simple";
+        Type = "notify";
         User = "matrix-synapse";
         Group = "matrix-synapse";
         WorkingDirectory = cfg.dataDir;
