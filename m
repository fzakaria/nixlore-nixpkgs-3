From: "Taran Lynn" <taranlynn0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenlive: add missing dependencies
Date: Tue, 06 Aug 2019 16:46:57 +0000
Message-ID: <66220.patch.7c7d867ac899@nixpkgs.nixlore.dev>
In-Reply-To: <66220@nixpkgs.nixlore.dev>
References: <66220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66220/commits/7c7d867ac8997b8fb66c9b1476264c015078b080
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breeze is needed for UI elements, frei0r for effects, and ffmpeg-full
for ffplay to handle playback.
---
 pkgs/applications/kde/kdenlive.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/kdenlive.nix b/pkgs/applications/kde/kdenlive.nix
index a42210e6e403..fa75dd1eb97a 100644
--- a/pkgs/applications/kde/kdenlive.nix
+++ b/pkgs/applications/kde/kdenlive.nix
@@ -1,6 +1,8 @@
 { mkDerivation
 , lib
 , extra-cmake-modules
+, breeze-icons
+, breeze-qt5
 , kdoctools
 , kconfig
 , kcrash
@@ -19,7 +21,8 @@
 , shared-mime-info
 , libv4l
 , kfilemetadata
-, ffmpeg
+, ffmpeg-full
+, frei0r
 , phonon-backend-gstreamer
 , qtdeclarative
 , qtquickcontrols
@@ -37,6 +40,8 @@ mkDerivation {
     kdoctools
   ];
   buildInputs = [
+    breeze-icons
+    breeze-qt5
     kconfig
     kcrash
     kdbusaddons
@@ -59,7 +64,8 @@ mkDerivation {
     qtwebkit
     shared-mime-info
     libv4l
-    ffmpeg
+    ffmpeg-full
+    frei0r
     rttr
     kpurpose
     kdeclarative
