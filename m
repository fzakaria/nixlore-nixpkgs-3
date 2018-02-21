From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] only enable pulseaudio by default if alsa is also enabled
Date: Wed, 21 Feb 2018 20:21:08 +0000
Message-ID: <35292.patch.7de4990f51fa@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292/commits/7de4990f51faee605a7c2bfcd3cf142220096b9c
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index b7c44dcdc196..99696235a80a 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -87,7 +87,8 @@ in {
     hardware.pulseaudio = {
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = config.sound.enable;
+        defaultText = "config.sound.enable";
         description = ''
           Whether to enable the PulseAudio sound server.
         '';
