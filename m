From: "Ben Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Consul Startup Dependency
Date: Sat, 03 Oct 2015 04:43:13 +0000
Message-ID: <10192.patch.6753fdc462e0@nixpkgs.nixlore.dev>
In-Reply-To: <10192@nixpkgs.nixlore.dev>
References: <10192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10192/commits/6753fdc462e080c98905ededcfe42312b4a77a1f
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add systemd-udev-settle.service to systemd definition
---
 nixos/modules/services/networking/consul.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index 66838735c4da..8703738fb2b9 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -160,7 +160,7 @@ in
 
       systemd.services.consul = {
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ] ++ systemdDevices;
+        after = [ "network.target" "systemd-udev-settle.service" ] ++ systemdDevices;
         bindsTo = systemdDevices;
         restartTriggers = [ config.environment.etc."consul.json".source ]
           ++ mapAttrsToList (_: d: d.source)
