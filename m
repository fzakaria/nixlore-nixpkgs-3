From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] environment.etc change type: xserver.nix
Date: Sun, 25 Aug 2019 18:40:41 +0000
Message-ID: <67458.patch.172989144218@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/1729891442185d2435bfbed5ab5ac61b697b8298
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 48 +++++++++-----------------
 1 file changed, 17 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index c94a06438315..2045e4b4cf6e 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -588,39 +588,25 @@ in
       })
     ];
 
-    environment.etc =
-      (optionals cfg.exportConfiguration
-        [ { source = "${configFile}";
-            target = "X11/xorg.conf";
-          }
-          # -xkbdir command line option does not seems to be passed to xkbcomp.
-          { source = "${cfg.xkbDir}";
-            target = "X11/xkb";
-          }
-        ])
+    environment.etc = {
       # localectl looks into 00-keyboard.conf
-      ++ [
-        {
-          text = ''
-            Section "InputClass"
-              Identifier "Keyboard catchall"
-              MatchIsKeyboard "on"
-              Option "XkbModel" "${cfg.xkbModel}"
-              Option "XkbLayout" "${cfg.layout}"
-              Option "XkbOptions" "${cfg.xkbOptions}"
-              Option "XkbVariant" "${cfg.xkbVariant}"
-            EndSection
-          '';
-          target = "X11/xorg.conf.d/00-keyboard.conf";
-        }
-      ]
+      "X11/xorg.conf.d/00-keyboard.conf".text = ''
+        Section "InputClass"
+        Identifier "Keyboard catchall"
+        MatchIsKeyboard "on"
+        Option "XkbModel" "${cfg.xkbModel}"
+        Option "XkbLayout" "${cfg.layout}"
+        Option "XkbOptions" "${cfg.xkbOptions}"
+        Option "XkbVariant" "${cfg.xkbVariant}"
+        EndSection
+      '';
       # Needed since 1.18; see https://bugs.freedesktop.org/show_bug.cgi?id=89023#c5
-      ++ (let cfgPath = "/X11/xorg.conf.d/10-evdev.conf"; in
-        [{
-          source = xorg.xf86inputevdev.out + "/share" + cfgPath;
-          target = cfgPath;
-        }]
-      );
+      "/X11/xorg.conf.d/10-evdev.conf".source = xorg.xf86inputevdev.out + "/share/X11/xorg.conf.d/10-evdev.conf";
+    } // optionalAttrs cfg.exportConfiguration {
+      "X11/xorg.conf".source = "${configFile}";
+      # -xkbdir command line option does not seems to be passed to xkbcomp.
+      "X11/xkb".source = "${cfg.xkbDir}";
+    };
 
     environment.systemPackages =
       [ xorg.xorgserver.out
