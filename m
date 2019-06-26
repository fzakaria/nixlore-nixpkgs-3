From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome3: enable networkmanagerapplet by default
Date: Wed, 26 Jun 2019 17:55:18 +0000
Message-ID: <63820.patch.c4e7683ff7f4@nixpkgs.nixlore.dev>
In-Reply-To: <63820@nixpkgs.nixlore.dev>
References: <63820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63820/commits/c4e7683ff7f4b1bd07b86f584516b9dac244ce82
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkmanagerapplet includes nm-connection-editor which is (apparently)
required to edit bluetooth network connections in gnome-shell /
gnome-control-center.

Fixes this:

.gnome-control-[5383]: Failed to launch nm-connection-editor: Failed to execute child process “nm-connection-editor” (No such file or directory)
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index ef6820d33260..874fec3e9e8a 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -225,7 +225,9 @@ in {
     environment.systemPackages = pkgs.gnome3.corePackages ++ cfg.sessionPath
       ++ (pkgs.gnome3.removePackagesByName pkgs.gnome3.optionalPackages config.environment.gnome3.excludePackages) ++ [
       pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
-    ];
+    ] ++ (lib.optionals (config.networking.networkmanager.enable &&
+                         config.hardware.bluetooth.enable)
+          [ pkgs.gnome3.networkmanagerapplet ]);
 
     # Use the correct gnome3 packageSet
     networking.networkmanager.basePackages =
