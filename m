From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/do-agent: Depend on network-online.target
Date: Sat, 21 Sep 2019 04:28:19 +0000
Message-ID: <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
In-Reply-To: <69186@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186/commits/00a54207e01a27c60814828ac8f464f1d2c80c58
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/do-agent.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/do-agent.nix b/nixos/modules/services/monitoring/do-agent.nix
index a9471994e327..2d3fe2f79768 100644
--- a/nixos/modules/services/monitoring/do-agent.nix
+++ b/nixos/modules/services/monitoring/do-agent.nix
@@ -16,7 +16,8 @@ in
     systemd.services.do-agent = {
       description = "DigitalOcean Droplet Metrics Agent";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       serviceConfig = {
         ExecStart = "${pkgs.do-agent}/bin/do-agent --syslog";
         Restart = "always";
