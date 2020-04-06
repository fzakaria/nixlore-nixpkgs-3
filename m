From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] guvcview: move some packages to nativeBuildInputs
Date: Mon, 06 Apr 2020 07:38:50 +0000
Message-ID: <84449.patch.6bac53e691cc@nixpkgs.nixlore.dev>
In-Reply-To: <84449@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449/commits/6bac53e691cc0c4ead541977669b420e419cb860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/guvcview/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
index c74978ac0446..0f120ba01719 100644
--- a/pkgs/os-specific/linux/guvcview/default.nix
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    intltool
+    pkgconfig
     wrapGAppsHook
   ];
 
@@ -22,10 +24,8 @@ stdenv.mkDerivation rec {
     alsaLib
     ffmpeg
     gtk3
-    intltool
     libusb1
     libv4l
-    pkgconfig
     portaudio
     udev
     gsl
