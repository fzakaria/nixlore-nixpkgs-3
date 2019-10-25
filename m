From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lxd: rename option
Date: Fri, 25 Oct 2019 10:19:32 +0000
Message-ID: <71978.patch.3aa72903ba1d@nixpkgs.nixlore.dev>
In-Reply-To: <71978@nixpkgs.nixlore.dev>
References: <71978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71978/commits/3aa72903ba1d884344f7b44acf362a5c0006b7ec
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index fdc173c854d3..b4934a86cf56 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -35,11 +35,11 @@ in
           with nixos.
         '';
       };
-      productionSetup = mkOption {
+      recommendedSysctlSettings = mkOption {
         type = types.bool;
         default = false;
         description = ''
-          modifies various settings to avoid common pitfalls when
+          enables various settings to avoid common pitfalls when
           running containers requiring many file operations.
           Fixes errors like "Too many open files" or
           "neighbour: ndisc_cache: neighbor table overflow!".
@@ -95,7 +95,7 @@ in
       subGidRanges = [ { startGid = 1000000; count = 65536; } ];
     };
 
-    boot.kernel.sysctl = mkIf cfg.productionSetup {
+    boot.kernel.sysctl = mkIf cfg.recommendedSysctlSettings {
       "fs.inotify.max_queued_events" = 1048576;
       "fs.inotify.max_user_instances" = 1048576;
       "fs.inotify.max_user_watches" = 1048576;
