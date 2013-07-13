From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidsynth: fix build on darwin
Date: Sat, 13 Jul 2013 21:35:30 +0000
Message-ID: <745.patch.b4dbb8e4983e@nixpkgs.nixlore.dev>
In-Reply-To: <745@nixpkgs.nixlore.dev>
References: <745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/745/commits/b4dbb8e4983efe6d834cad8551c5d327bb7c76ce
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove unnecessary include
---
 pkgs/applications/audio/fluidsynth/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
index 413e7d0661b0..b0c5a88cb1a6 100644
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ b/pkgs/applications/audio/fluidsynth/default.nix
@@ -13,7 +13,6 @@ stdenv.mkDerivation  rec {
   preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
     sed -i '40 i\
     #include <CoreAudio/AudioHardware.h>\
-    #include <CoreAudio/AudioHardwareBase.h>\
     #include <CoreAudio/AudioHardwareDeprecated.h>' \
     src/drivers/fluid_coreaudio.c
   '';
