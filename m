From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/92] Revert "fix eval"
Date: Sun, 09 Jun 2019 10:32:06 +0000
Message-ID: <62889.patch.4416712772fb@nixpkgs.nixlore.dev>
In-Reply-To: <62889@nixpkgs.nixlore.dev>
References: <62889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62889/commits/4416712772fbd893413342a2b8e5064c0c174b77
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was not sufficient.

This reverts commit bce1f11f5df0c70750b35c1d43936897ba74176b.
---
 pkgs/servers/pulseaudio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index f14fb0a8a783..66db4f32eea8 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -4,6 +4,7 @@
 , avahi, libjack2, libasyncns, lirc, dbus
 , sbc, bluez5, udev, openssl, fftwFloat
 , speexdsp, systemd, webrtc-audio-processing
+, fetchpatch
 
 , x11Support ? false
 
