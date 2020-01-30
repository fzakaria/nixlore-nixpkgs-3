From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup
Date: Thu, 30 Jan 2020 01:03:53 +0000
Message-ID: <78798.patch.23a0ab901ddd@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798/commits/23a0ab901dddc2bb54eb4af2c1c1660936e951da
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/lsb.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/lsb.nix b/nixos/modules/config/lsb.nix
index c8240c2e5883..e2fc1a862f95 100644
--- a/nixos/modules/config/lsb.nix
+++ b/nixos/modules/config/lsb.nix
@@ -70,10 +70,10 @@
       SDL SDL_image SDL_mixer SDL_ttf SDL2 SDL2_image SDL2_mixer SDL2_ttf
 
       # Imaging
-      cups libsane
+      cups sane-backend
 
       # Trial Use
-      libpng15 gtk3
+      libpng gtk3
 
     ];
 
@@ -92,13 +92,13 @@
       pathsToLink = ["/lib"];
       ignoreCollisions = true;
     };
-  in lib.mkIf config.environment.lsb.enable ({
+  in lib.mkIf config.environment.lsb.enable (lib.mkMerge [{
     environment.sessionVariables.LD_LIBRARY_PATH =
       "${base-libs64}/lib${lib.optionalString config.environment.lsb.support32Bit ":${base-libs32}/lib"}";
 
     environment.systemPackages = with pkgs; [
       # Core
-      bc gnum4 man lsb-release file psmisc ed gettext util-linux
+      bc gnum4 man lsb-release file psmisc ed gettext utillinux
 
       # Languages
       python2 perl python3
@@ -117,12 +117,12 @@
     ];
 
     environment.ld-linux = true;
-  } // lib.mkIf config.environment.lsb.enableDesktop {
+  } (lib.mkIf config.environment.lsb.enableDesktop {
     hardware.opengl.enable = lib.mkDefault true;
     hardware.pulseaudio.enable = lib.mkDefault true;
-  } // lib.mkIf (config.environment.lsb.support32Bit && config.environment.lsb.enableDesktop) {
+  }) (lib.mkIf (config.environment.lsb.support32Bit && config.environment.lsb.enableDesktop) {
     hardware.opengl.driSupport32Bit = lib.mkDefault true;
     hardware.pulseaudio.support32Bit = lib.mkDefault true;
-  });
+  })]);
 
 }
