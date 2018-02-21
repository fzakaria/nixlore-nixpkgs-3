From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pulseaudio-by-default: implement fpletz' review suggestion
Date: Wed, 21 Feb 2018 20:21:10 +0000
Message-ID: <35292.patch.452a8eca3b9c@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292/commits/452a8eca3b9c20f40111b00cb6bb5ea30d9fb5e3
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 99696235a80a..0fb3a9119e45 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -87,7 +87,6 @@ in {
     hardware.pulseaudio = {
       enable = mkOption {
         type = types.bool;
-        default = config.sound.enable;
         defaultText = "config.sound.enable";
         description = ''
           Whether to enable the PulseAudio sound server.
@@ -209,6 +208,8 @@ in {
         source = clientConf;
       };
 
+      hardware.pulseaudio.enable = mkDefault config.sound.enable;
+
       hardware.pulseaudio.configFile = mkDefault "${getBin overriddenPackage}/etc/pulse/default.pa";
     }
 
