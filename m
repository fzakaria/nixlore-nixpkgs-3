From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/lemurs: start without waiting for other units
Date: Thu, 31 Dec 2026 13:57:07 +0000
Message-ID: <609838.patch.47cef2b765ea@nixpkgs.nixlore.dev>
In-Reply-To: <609838@nixpkgs.nixlore.dev>
References: <609838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609838/commits/47cef2b765eabcbbc553b3a0463c0bdad3f084a2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=idle` keeps systemd from printing over lemurs by delaying it until
all start jobs finish, for up to 5 seconds. Hide the status messages
while lemurs runs instead.
---
 nixos/modules/services/display-managers/lemurs.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index 76ba0ed1abc2..64cc47856e91 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -19,6 +19,10 @@ let
         "args"
       ]
     ) rules;
+
+  setShowStatus =
+    mode:
+    ''-${config.systemd.package}/bin/busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager SetShowStatus s "${mode}"'';
 in
 {
   imports = [
@@ -145,7 +149,13 @@ in
         ];
       };
       serviceConfig = {
-        Type = "idle";
+        # Hide systemd's status messages while lemurs runs. `Type=idle` would also
+        # keep them off the screen, but it delays the start by up to 5 seconds.
+        Type = "simple";
+        ExecStartPre = [ (setShowStatus "no") ];
+        # Restores the configured mode
+        ExecStopPost = [ (setShowStatus "") ];
+
         # Defaults from lemurs upstream configuration
         StandardInput = "tty";
         TTYPath = "/dev/tty1";
