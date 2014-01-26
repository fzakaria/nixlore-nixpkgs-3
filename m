From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Try to get virtualbox opengl support to work
Date: Sun, 26 Jan 2014 23:38:33 +0000
Message-ID: <1608.patch.c02766f29f82@nixpkgs.nixlore.dev>
In-Reply-To: <1608@nixpkgs.nixlore.dev>
References: <1608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1608/commits/c02766f29f828018ddfd012021351f564d6f0e4a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/mesa.nix                             | 2 ++
 .../virtualization/virtualbox/guest-additions/default.nix       | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/mesa.nix b/nixos/modules/services/x11/mesa.nix
index f892a1517582..b025acde4cf4 100644
--- a/nixos/modules/services/x11/mesa.nix
+++ b/nixos/modules/services/x11/mesa.nix
@@ -83,6 +83,8 @@ in {
           ''
         else if elem "ati_unfree" cfg.videoDrivers then
           "ln -sf ${kernelPackages.ati_drivers_x11} /run/opengl-driver"
+        else if elem "virtualbox" cfg.videoDrivers then
+          "ln -sf ${kernelPackages.virtualboxGuestAdditions} /run/opengl-driver"
         else
           ''
             ${optionalString cfg.driSupport "ln -sf ${pkgs.mesa_drivers} /run/opengl-driver"}
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 805e0b867d97..aaaab0432798 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
 
     for i in lib/VBoxOGL*.so
     do
-        patchelf --set-rpath $out/lib:${dbus}/lib $i
+        patchelf --set-rpath ${dbus}/lib:${libX11}/lib:${libXcomposite}/lib:${libXdamage}/lib:${libXfixes}/lib:${libXext}/lib:$out/lib $i
     done
 
     # Remove references to /usr from various scripts and files
