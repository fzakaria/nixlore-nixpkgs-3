From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/36] environment.etc change type: pulseaudio.nix
Date: Sun, 25 Aug 2019 18:41:03 +0000
Message-ID: <67458.patch.81cf16fc1a5a@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/81cf16fc1a5ac6d7e255cb0e80cc19f89342ba41
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 30 +++++++++--------------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 5c3e39302583..bacee76d4d13 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -215,10 +215,7 @@ in {
 
   config = mkMerge [
     {
-      environment.etc = singleton {
-        target = "pulse/client.conf";
-        source = clientConf;
-      };
+      environment.etc."pulse/client.conf".source = clientConf;
 
       hardware.pulseaudio.configFile = mkDefault "${getBin overriddenPackage}/etc/pulse/default.pa";
     }
@@ -228,19 +225,12 @@ in {
 
       sound.enable = true;
 
-      environment.etc = [
-        { target = "asound.conf";
-          source = alsaConf; }
-
-        { target = "pulse/daemon.conf";
-          source = writeText "daemon.conf" (lib.generators.toKeyValue {} cfg.daemon.config); }
-
-        { target = "openal/alsoft.conf";
-          source = writeText "alsoft.conf" "drivers=pulse"; }
-
-        { target = "libao.conf";
-          source = writeText "libao.conf" "default_driver=pulse"; }
-      ];
+      environment.etc = {
+        "asound.conf".source = alsaConf;
+        "pulse/daemon.conf".text = lib.generators.toKeyValue {} cfg.daemon.config;
+        "openal/alsoft.conf".text = "drivers=pulse";
+        "libao.conf".text = "default_driver=pulse";
+      };
 
       # Disable flat volumes to enable relative ones
       hardware.pulseaudio.daemon.config.flat-volumes = mkDefault "no";
@@ -275,10 +265,8 @@ in {
     })
 
     (mkIf nonSystemWide {
-      environment.etc = singleton {
-        target = "pulse/default.pa";
-        source = myConfigFile;
-      };
+      environment.etc."pulse/default.pa".source = myConfigFile;
+
       systemd.user = {
         services.pulseaudio = {
           restartIfChanged = true;
