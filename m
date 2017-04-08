From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] firefoxPackages: implement privacySupport option
Date: Sat, 08 Apr 2017 00:12:05 +0000
Message-ID: <24733.patch.91f0d77f4e64@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733/commits/91f0d77f4e64e17e59285ac94b4765fd1c6978f3
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index adf04c424aa0..51307272db26 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -13,19 +13,30 @@
 
 ### optionals
 
+## optional libraries
+
 , alsaSupport ? true, alsaLib
 , pulseaudioSupport ? true, libpulseaudio
 , ffmpegSupport ? true, gstreamer, gst-plugins-base
 , gtk3Support ? true, gtk2, gtk3, wrapGAppsHook
 
-, webrtcSupport ? true
-, geolocationSupport ? true
+## privacy-related options
+
+, privacySupport ? false
+
+# WARNING: NEVER set any of the options below to `true` by default.
+# Set to `privacySupport` or `false`.
+
+, webrtcSupport ? !privacySupport
+, geolocationSupport ? !privacySupport
 , googleAPISupport ? geolocationSupport
 , crashreporterSupport ? false
 
 , safeBrowsingSupport ? false
 , drmSupport ? false
 
+## other
+
 # If you want the resulting program to call itself "Firefox" instead
 # of "Nightly" or whatever, enable this option.  However, those
 # binaries may not be distributed without permission from the
