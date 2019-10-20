From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redis module fails to disable Transparent Huge Pages (THP) in container
Date: Sun, 20 Oct 2019 18:42:33 +0000
Message-ID: <71414.c544279867@nixpkgs.nixlore.dev>
In-Reply-To: <71414@nixpkgs.nixlore.dev>
References: <71414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71414#issuecomment-544279867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably fix this by setting `vm.nr_hugepages = 0` via the NixOS module system, which should have the same effect (on systems that can set this value), and not cause a failing systemd unit when run inside a container.

@maralorn, can you test whether the following works for you?

```diff
diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 9c389d80a6d..eab7a2ce7be 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -188,6 +188,7 @@ in
 
     boot.kernel.sysctl = mkIf cfg.vmOverCommit {
       "vm.overcommit_memory" = "1";
+      "vm.nr_hugepages" = "0";
     };
 
     networking.firewall = mkIf cfg.openFirewall {
@@ -198,14 +199,6 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    systemd.services.disable-transparent-huge-pages = {
-      description = "Disable Transparent Huge Pages (required by Redis)";
-      before = [ "redis.service" ];
-      wantedBy = [ "redis.service" ];
-      script = "echo never > /sys/kernel/mm/transparent_hugepage/enabled";
-      serviceConfig.Type = "oneshot";
-    };
-
     systemd.services.redis =
       { description = "Redis Server";
```
