From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pulseaudio: allow non-root access in system-wide mode
Date: Sat, 25 Nov 2017 21:37:10 +0000
Message-ID: <32044.patch.045d4a26c69a@nixpkgs.nixlore.dev>
In-Reply-To: <32044@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044/commits/045d4a26c69a4b80c073f46e84e4c2a8d23140de
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index c99716b9f3c8..9aa07b74115a 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -46,6 +46,7 @@ let
   gid = ids.gids.pulseaudio;
 
   stateDir = "/run/pulse";
+  cookiePath = "${stateDir}/.config/pulse/cookie";
 
   # Create pulse/client.conf even if PulseAudio is disabled so
   # that we can disable the autospawn feature in programs that
@@ -268,16 +269,25 @@ in {
         extraGroups = [ "audio" ];
         description = "PulseAudio system service user";
         home = stateDir;
-        createHome = true;
       };
 
+      users.groups.pulse-access = {};
+
+      # Pulseaudio creates auth files like .esd_auth and cookie in user
+      # read-only mode, but then users are not able to use pulseaudio.
+      system.activationScripts.pulse = ''
+        umask 027
+        mkdir -p $(dirname ${cookiePath})
+        touch "${cookiePath}" "${stateDir}/.esd_auth"
+        chown -R pulse:pulse-access "${stateDir}"
+      '';
+
       users.extraGroups.pulse.gid = gid;
 
       systemd.services.pulseaudio = {
         description = "PulseAudio System-Wide Server";
         wantedBy = [ "sound.target" ];
         before = [ "sound.target" ];
-        environment.PULSE_RUNTIME_PATH = stateDir;
         serviceConfig = {
           Type = "notify";
           ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
@@ -286,7 +296,7 @@ in {
         };
       };
 
-      environment.variables.PULSE_COOKIE = "${stateDir}/.config/pulse/cookie";
+      environment.variables.PULSE_COOKIE = cookiePath;
     })
   ];
 
