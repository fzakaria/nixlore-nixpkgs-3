From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos: clarify documentation of sound.enable
Date: Wed, 21 Feb 2018 20:21:09 +0000
Message-ID: <35292.patch.4f83da8ed79e@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292/commits/4f83da8ed79ec56b0f2e66cf0b998abad9c50da7
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index acf48d3c3d03..69e82fb83003 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -23,7 +23,8 @@ in
         type = types.bool;
         default = true;
         description = ''
-          Whether to enable ALSA sound.
+          Whether to enable ALSA sound. Will also enable pulseaudio unless
+          <option>hardware.pulseaudio.enable</option> is set to false.
         '';
       };
 
