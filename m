From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS/auto-upgrade: Add optional randomized delay
Date: Thu, 27 Feb 2020 20:46:58 +0000
Message-ID: <81204.patch.12e4d2cc3858@nixpkgs.nixlore.dev>
In-Reply-To: <81204@nixpkgs.nixlore.dev>
References: <81204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81204/commits/12e4d2cc38582d00b13eb1b510e74ecef58cb66c
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 7fe066991918..2c7b3e8ef689 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -63,6 +63,15 @@ let cfg = config.system.autoUpgrade; in
         '';
       };
 
+      randomizedDelaySec = mkOption {
+        default = 0;
+        type = types.int;
+        description = ''
+          Add a randomized delay (in seconds) to wait before automatically
+          upgrading. The delay will be chosen between zero and this value.
+        '';
+      };
+
     };
 
   };
@@ -109,6 +118,9 @@ let cfg = config.system.autoUpgrade; in
       startAt = cfg.dates;
     };
 
+    systemd.timers.nixos-upgrade.timerConfig.RandomizedDelaySec =
+        toString cfg.randomizedDelaySec;
+
   };
 
 }
