From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] Another (hopefully final) attempt to fix deps
Date: Tue, 26 Apr 2016 09:00:48 +0000
Message-ID: <14995.patch.f899e977e62b@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/f899e977e62b7bdd0b148ebf1c8ca9f8039689b0
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Moving the ENC seed is required by fc-manage, so we tell systemd
  exactly that fact.
- Rewrite serial console liveness timer.

Re #19852
---
 .../infrastructure/fcio/default.nix           | 22 ++++++++++++-------
 nixos/modules/flyingcircus/manage/default.nix |  3 +--
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 0afe98b7bdb0..035f7dcdb029 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -41,6 +41,7 @@ with lib;
     else "default";
 
   services.openssh.permitRootLogin = "without-password";
+  services.journald.extraConfig = "SystemMaxUse=5%";
 
   fileSystems."/".device = "/dev/disk/by-label/root";
   fileSystems."/tmp".device = "/dev/disk/by-label/tmp";
@@ -63,20 +64,25 @@ with lib;
     RuntimeWatchdogSec=60
   '';
 
+  systemd.timers.serial-console-liveness = {
+    description = "Timer for Serial console liveness marker";
+    requiredBy = [ "serial-getty@ttyS0.service" ];
+    timerConfig = {
+      Unit = "serial-console-liveness.service";
+      OnActiveSec = "1s";
+      OnUnitActiveSec = "10m";
+    };
+  };
+
   systemd.services.serial-console-liveness = {
     description = "Serial console liveness marker";
-    wantedBy = [ "serial-getty@ttyS0.service" ];
-    script = ''
-      while true; do
-          echo "$(date) -- SERIAL CONSOLE IS LIVE --" > /dev/ttyS0
-          sleep 300;
-      done
-      '';
+    serviceConfig.Type = "oneshot";
+    script = "echo \"$(date) -- SERIAL CONSOLE IS LIVE --\" > /dev/ttyS0";
   };
 
   systemd.services.enc-move-seed = {
     description = "move ENC seed into final location at /etc/nixos";
-    wantedBy = [ "timers.target" ];
+    wantedBy = [ "fc-manage.service" ];
     serviceConfig.Type = "oneshot";
     script = ''
       if [[ ! -e /etc/nixos/enc.json && -e /tmp/fc-data/enc.json ]]; then
diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 56f8395da64a..3cb277d1c868 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -60,14 +60,13 @@ with lib;
         description = "Timer for fc-manage";
         after = [ "network-online.target" ];
         wantedBy = [ "timers.target" ];
-        enable = true;
         timerConfig = {
           Unit = "fc-manage.service";
           # XXX This 10s thing is annoying. There seems to be an issue that
           # networking isn't _really_ up when the timer triggers for the
           # first time even though the 'network-online.target' is waited
           # for.
-          OnBootSec = "20s";
+          OnActiveSec = "5s";
           OnUnitActiveSec = "10m";
           # Not yet supported by our systemd version.
           # RandomSec = "3m";
