From: "lassulus" <lass@aidsballs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio.nix: user and group are now pulseaudio
Date: Wed, 06 May 2015 00:14:52 +0000
Message-ID: <7718.patch.066c94ceaa5a@nixpkgs.nixlore.dev>
In-Reply-To: <7718@nixpkgs.nixlore.dev>
References: <7718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7718/commits/066c94ceaa5ac5bcdd0648aec63c842e002e24ab
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index c41e4ea604d5..71f0f90d2e15 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -143,17 +143,17 @@ in {
     })
 
     (mkIf systemWide {
-      users.extraUsers.pulse = {
+      users.extraUsers.pulseaudio = {
         # For some reason, PulseAudio wants UID == GID.
         uid = assert uid == gid; uid;
-        group = "pulse";
+        group = "pulseaudio";
         extraGroups = [ "audio" ];
         description = "PulseAudio system service user";
         home = stateDir;
         createHome = true;
       };
 
-      users.extraGroups.pulse.gid = gid;
+      users.extraGroups.pulseaudio.gid = gid;
 
       systemd.services.pulseaudio = {
         description = "PulseAudio System-Wide Server";
