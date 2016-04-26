From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] Move ENC seed during boot
Date: Tue, 26 Apr 2016 09:00:30 +0000
Message-ID: <14995.patch.83a97cf95425@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/83a97cf954255143b58557b30a7af1e9931142d1
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #10852
---
 .../flyingcircus/infrastructure/fcio/default.nix    | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 5aa8d997cd64..0afe98b7bdb0 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -58,7 +58,6 @@ with lib;
     ];
   };
 
-
   systemd.ctrl-alt-del = "poweroff.target";
   systemd.extraConfig = ''
     RuntimeWatchdogSec=60
@@ -75,4 +74,16 @@ with lib;
       '';
   };
 
+  systemd.services.enc-move-seed = {
+    description = "move ENC seed into final location at /etc/nixos";
+    wantedBy = [ "timers.target" ];
+    serviceConfig.Type = "oneshot";
+    script = ''
+      if [[ ! -e /etc/nixos/enc.json && -e /tmp/fc-data/enc.json ]]; then
+        echo "found ENC seed in /tmp/fc-data"
+        mv /tmp/fc-data/enc.json /etc/nixos/enc.json
+        chmod 0640 /etc/nixos/enc.json
+      fi
+    '';
+  };
 }
