From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/ly: start without waiting for other units
Date: Thu, 31 Dec 2026 13:57:06 +0000
Message-ID: <609838.patch.f2b91dc15402@nixpkgs.nixlore.dev>
In-Reply-To: <609838@nixpkgs.nixlore.dev>
References: <609838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609838/commits/f2b91dc15402606d59f84b3bc500ed05cb298a10
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=idle` keeps systemd from printing over ly by delaying it until all
start jobs finish, for up to 5 seconds. Hide the status messages while
ly runs instead.

A graphical session can crash if it starts before the GPU driver has
replaced simpledrm. So automatic login keeps the delay, as it makes the
crash less likely.
---
 nixos/modules/services/display-managers/ly.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 0076eb0e6763..0290a9eed31a 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -60,6 +60,10 @@ let
 
   cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
 
+  setShowStatus =
+    mode:
+    ''-${config.systemd.package}/bin/busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager SetShowStatus s "${mode}"'';
+
 in
 {
   options = {
@@ -226,11 +230,22 @@ in
         ];
 
         serviceConfig = {
+          # Graphical sessions can crash if they start before the GPU driver has
+          # replaced simpledrm. With automatic login, this delay makes that less
+          # likely.
           Type = "idle";
           StandardInput = "tty";
           TTYPath = "/dev/tty${toString finalConfig.x_vt}";
           TTYReset = "yes";
           TTYVHangup = "yes";
+        }
+        // optionalAttrs (!finalConfig ? auto_login_user) {
+          # Hide systemd's status messages while ly runs. `Type=idle` would also
+          # keep them off the screen, but it delays the start by up to 5 seconds.
+          Type = "simple";
+          ExecStartPre = [ (setShowStatus "no") ];
+          # Restores the configured mode
+          ExecStopPost = [ (setShowStatus "") ];
         };
       };
     };
