From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Drop darwin.cf-private
Date: Wed, 16 Oct 2019 07:16:01 +0000
Message-ID: <71216.patch.6d0436c79b49@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216/commits/6d0436c79b49d982976d36938231f0eb5960bc2c
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed presumably in #63381
---
 pkgs/misc/emulators/wine/base.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
index e0e2519bfb24..cede0c05936b 100644
--- a/pkgs/misc/emulators/wine/base.nix
+++ b/pkgs/misc/emulators/wine/base.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
   ++ lib.optionals stdenv.isDarwin (with pkgs.buildPackages.darwin.apple_sdk.frameworks; [
      CoreServices Foundation ForceFeedback AppKit OpenGL IOKit DiskArbitration Security
      ApplicationServices AudioToolbox CoreAudio AudioUnit CoreMIDI OpenAL OpenCL Cocoa Carbon
-     # Needed for CFNotificationCenterAddObserver symbols.
-	   pkgs.buildPackages.darwin.cf-private
   ])
   ++ lib.optionals stdenv.isLinux  (with pkgs.xorg; [
      libXi libXcursor libXrandr libXrender libXxf86vm libXcomposite libXext
