From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [nixos/prometheus] promTypes.filter.value -> promTypes.filter.values
Date: Tue, 28 Apr 2020 18:13:22 +0000
Message-ID: <86239.patch.8389fb8f169b@nixpkgs.nixlore.dev>
In-Reply-To: <86239@nixpkgs.nixlore.dev>
References: <86239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86239/commits/8389fb8f169bf770cdadf856030bf698ff0baeec
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new configuration name for this is plural. Currently, attempting to enable ec2 SD results in a `promtool check config` error
---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 84a72afac2f7..76b1f755447b 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -307,7 +307,7 @@ let
         '';
       };
 
-      value = mkOption {
+      values = mkOption {
         type = types.listOf types.str;
         default = [];
         description = ''
