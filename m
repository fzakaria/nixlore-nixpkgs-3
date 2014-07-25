From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix trackpoint configuration on some systems
Date: Fri, 25 Jul 2014 11:28:13 +0000
Message-ID: <3370.patch.49e6ef2a1916@nixpkgs.nixlore.dev>
In-Reply-To: <3370@nixpkgs.nixlore.dev>
References: <3370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3370/commits/49e6ef2a19161ffbbdede9451bf22b0d33cd71cb
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/trackpoint.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
index 4be2c3eb4c47..25ada145ac69 100644
--- a/nixos/modules/tasks/trackpoint.nix
+++ b/nixos/modules/tasks/trackpoint.nix
@@ -54,10 +54,17 @@ with lib;
         task = true;
 
         script = ''
-          echo -n ${toString config.hardware.trackpoint.sensitivity} \
-            > /sys/devices/platform/i8042/serio1/sensitivity
-          echo -n ${toString config.hardware.trackpoint.speed} \
-            > /sys/devices/platform/i8042/serio1/speed
+          for directory in /sys/devices/platform/i8042/serio1 \
+                           /sys/devices/platform/i8042/serio1/serio2 \
+                           /sys/devices/platform/i8042/serio4/serio5; do
+            if [ -e "$directory/speed" ]; then
+              echo -n ${toString config.hardware.trackpoint.speed} \
+                > "$directory/speed"
+              echo -n ${toString config.hardware.trackpoint.sensitivity} \
+                > "$directory/sensitivity"
+              break
+            fi
+          done
         '';
       };
          
