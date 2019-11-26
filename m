From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/73] feat: add 2d session
Date: Tue, 26 Nov 2019 03:11:19 +0000
Message-ID: <74242.patch.72b212e40ab6@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/72b212e40ab65bb507dde16c4d355dafd454ecf8
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 5a197968fa6f..f6d6fe2ff534 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -45,14 +45,23 @@ in
       "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
     ];
 
-    services.xserver.desktopManager.session = [{
-      name = "cinnamon";
-      bgSupport = true;
-      start = ''
-        ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-common}/bin/cinnamon-session-cinnamon & # cinnamon-session-cinnamon &
-        # or cinnamon-session-cinnamon2d for 2d/sw-rendering. how to add?
-        waitPID=$!
-      '';
-    }];
+    services.xserver.desktopManager.session = [
+      {
+        name = "cinnamon";
+        bgSupport = true;
+        start = ''
+          ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-common}/bin/cinnamon-session-cinnamon &
+          waitPID=$!
+        '';
+      }
+      {
+        name = "cinnamon2d";
+        bgSupport = true;
+        start = ''
+          ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-common}/bin/cinnamon-session-cinnamon2d &
+          waitPID=$!
+        '';
+      }
+    ];
   };
 }
