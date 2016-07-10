From: "Jookia" <166291@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio: Add support for package configuration files.
Date: Sun, 10 Jul 2016 08:16:08 +0000
Message-ID: <16834.patch.a38522fd11c9@nixpkgs.nixlore.dev>
In-Reply-To: <16834@nixpkgs.nixlore.dev>
References: <16834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16834/commits/a38522fd11c91d2de319bf6699dc853b01657ef1
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a fashion like udev's support, this patch allows configurations from packages
to be merged in to directories for PulseAudio to read from. Currently supported
directories are the alsa-mixer mdoule's profile-sets and paths.

This is accomplished by configuring the PulseAudio daemon to read directories
from /etc/pulse/alsa-mixer, and having NixOS generate that directory.
---
 nixos/modules/config/pulseaudio.nix | 50 ++++++++++++++++++++++++++---
 pkgs/servers/pulseaudio/default.nix |  7 +++-
 2 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 06ce52004202..632d787beaea 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -78,6 +78,32 @@ let
     }
   '');
 
+  # Create a directory full of configuration files for PulseAudio to use for
+  # various modules. Packages are scanned similiar how udev does it.
+  alsaMixerConf = stdenv.mkDerivation {
+    name = "pulseaudio-alsamixer";
+
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    buildCommand = ''
+      mkdir -p $out/{profile-sets,paths}
+      shopt -s nullglob
+      set +o pipefail
+
+      function copy_dir() {
+        for j in $1/$2/*; do
+          cat $j > $out/$2/$(basename $j)
+        done
+      }
+
+      for i in ${overriddenPackage.out} ${toString cfg.packages}; do
+        echo "Adding ALSA configuration for package $i"
+        copy_dir $i/share/pulseaudio/alsa-mixer profile-sets
+        copy_dir $i/share/pulseaudio/alsa-mixer paths
+      done
+    '';
+  };
 in {
 
   options = {
@@ -139,6 +165,18 @@ in {
         '';
       };
 
+      packages = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        description = ''
+          List of packages containing additional PulseAudio configuration.
+          All files found in the following directories:
+          <filename><replaceable>pkg</replaceable>/share/lib/pulseaudio/alsa-mixer/profile-sets</filename>
+          <filename><replaceable>pkg</replaceable>/share/lib/pulseaudio/alsa-mixer/paths</filename>
+          will be included.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pulseaudioLight;
@@ -204,10 +242,14 @@ in {
     (mkIf cfg.enable {
       environment.systemPackages = [ overriddenPackage ];
 
-      environment.etc = singleton {
-        target = "asound.conf";
-        source = alsaConf;
-      };
+      environment.etc = [
+        { target = "asound.conf";
+          source = alsaConf;
+        }
+        { target = "pulse/alsa-mixer";
+          source = alsaMixerConf;
+        }
+      ];
 
       # Allow PulseAudio to get realtime priority using rtkit.
       security.rtkit.enable = true;
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index b6ac7f9475b1..338581149a8a 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -66,7 +66,12 @@ stdenv.mkDerivation rec {
       ++ lib.optional zeroconfSupport  avahi
     );
 
-  preConfigure = ''
+  preConfigure = lib.optionalString (!libOnly) ''
+    mixerDir="/etc/pulse/alsa-mixer"
+    sed -i "src/Makefile.am" \
+        -e 's|\(PA.*PATHS.*\)=".*"|\1\\\"'$mixerDir'/paths\\\"|g' \
+        -e 's|\(PA.*PROFILE_SETS.*\).".*"|\1\\\"'$mixerDir'/profile-sets\\\"|g'
+  '' + ''
     # Performs and autoreconf
     export NOCONFIGURE="yes"
     patchShebangs bootstrap.sh
