From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/do-agent: Update description
Date: Sat, 21 Sep 2019 04:28:15 +0000
Message-ID: <69186.patch.1745ab38a018@nixpkgs.nixlore.dev>
In-Reply-To: <69186@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186/commits/1745ab38a0189299f15d0b31a9d1ddf85d871d50
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/do-agent/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/do-agent/default.nix b/pkgs/servers/monitoring/do-agent/default.nix
index 025aa2024d0d..9a180b24383d 100644
--- a/pkgs/servers/monitoring/do-agent/default.nix
+++ b/pkgs/servers/monitoring/do-agent/default.nix
@@ -19,9 +19,11 @@ buildGoModule rec {
   modSha256 = "0ydjwxdkcz0blpzwapiaq66vh7nrcg4j91z6h7v4ynnw2rgp7pmy";
 
   meta = with lib; {
-    description = ''
-      Collects system metrics from a DigitalOcean Droplet (on which the program
-      runs) and sends them to DigitalOcean
+    description = "DigitalOcean droplet system metrics agent";
+    longDescription = ''
+      do-agent is a program provided by DigitalOcean that collects system
+      metrics from a DigitalOcean Droplet (on which the program runs) and sends
+      them to DigitalOcean to provide resource usage graphs and alerting.
     '';
     homepage = https://github.com/digitalocean/do-agent;
     license = licenses.asl20;
