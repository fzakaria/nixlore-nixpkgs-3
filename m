From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] networkmanager: no network-manager.service symlink
Date: Thu, 03 Oct 2019 14:12:26 +0000
Message-ID: <70325.patch.75b09053add7@nixpkgs.nixlore.dev>
In-Reply-To: <70325@nixpkgs.nixlore.dev>
References: <70325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70325/commits/75b09053add750a811a443a45a5ff9ba23c3dcd4
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We removed the symlinks for the alias in
* f99bdb2b615da434e0f2814a5924a2aa6a7a1f66

but we also need to move this definition into the module.
Else we get issues like #70301.

Fixes #70301.
---
 nixos/modules/services/networking/networkmanager.nix | 5 ++++-
 pkgs/tools/networking/network-manager/default.nix    | 7 -------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index bef0ff365676..f880026bd0c3 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -463,7 +463,10 @@ in {
         mkdir -m 755 -p ${stateDirs}
       '';
 
-      aliases = [ "dbus-org.freedesktop.NetworkManager.service" ];
+      aliases = [
+        "dbus-org.freedesktop.NetworkManager.service"
+        "network-manager.service"
+      ];
     };
 
     systemd.services.NetworkManager-wait-online = {
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 490ebd0fa6bb..67cc26f01709 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -96,13 +96,6 @@ in stdenv.mkDerivation rec {
     ln -s $PWD/libnm/libnm.so.0 ${placeholder "out"}/lib/libnm.so.0
   '';
 
-  postInstall = ''
-    # Add the legacy service name from before #51382 to prevent NetworkManager
-    # from not starting back up:
-    # TODO: remove this once 19.10 is released
-    ln -s $out/etc/systemd/system/NetworkManager.service $out/etc/systemd/system/network-manager.service
-  '';
-
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
