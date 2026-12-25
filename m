From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] obs-studio: only depend on libdatachannel with webrtcSupport
Date: Fri, 25 Dec 2026 11:31:05 +0000
Message-ID: <607192.patch.331268f6684a@nixpkgs.nixlore.dev>
In-Reply-To: <607192@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192/commits/331268f6684ad1231e459c6b9cf4b25e1a48ca56
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index f411df75a00c..905fc2e49f0a 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -173,7 +173,6 @@ stdenv.mkDerivation (finalAttrs: {
     nlohmann_json
     websocketpp
     asio
-    libdatachannel
     qrcodegencpp
     rnnoise
     uthash
@@ -198,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals scriptingSupport ([ luajit ] ++ optional isLinux python3)
   ++ optional jackSupport libjack2
   ++ optional vlcSupport libvlc
+  ++ optional webrtcSupport libdatachannel
   ++ optional alsaSupport alsa-lib
   ++ optional pulseaudioSupport libpulseaudio
   ++ optionals pipewireSupport [
