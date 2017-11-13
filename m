From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] prometheus-node-exporter service: run as nobody again
Date: Mon, 13 Nov 2017 04:21:20 +0000
Message-ID: <31585.patch.0dd05780c3d6@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/0dd05780c3d6eed5546ad83bad0129d2c271aad6
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using DynamicUser breaks the systemd and logind collectors.

cc #30535

(cherry picked from commit 63bbada520fff237adf97dd5c846371df4e06c64)
---
 nixos/modules/services/monitoring/prometheus/node-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/node-exporter.nix b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
index b5b852438d77..5a7e35d22b3a 100644
--- a/nixos/modules/services/monitoring/prometheus/node-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
@@ -71,7 +71,7 @@ in {
       '';
       serviceConfig = {
         User = "nobody";
-        Restart  = "always";
+        Restart = "always";
         PrivateTmp = true;
         WorkingDirectory = /tmp;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
