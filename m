From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] pied: modernize
Date: Thu, 26 Nov 2026 14:41:47 +0000
Message-ID: <593662.patch.aa33dc1ccee2@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/aa33dc1ccee2dd1be6048a55766947e84b8c3a7e
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144147.HXdRUw0kAkIy5jQ39gFjNp-Tp9zW7MKwdvv2ZX9DcqI@z>

---
 pkgs/by-name/pi/pied/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
index ef1fbe58531b..7fc09d8d45f7 100644
--- a/pkgs/by-name/pi/pied/package.nix
+++ b/pkgs/by-name/pi/pied/package.nix
@@ -5,22 +5,20 @@
   gst_all_1,
 }:
 
-flutter347.buildFlutterApplication rec {
+flutter347.buildFlutterApplication (finalAttrs: {
   pname = "pied";
   version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "Elleo";
     repo = "pied";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5QnlbhsOmQx8DiKdTLQe0DAmKedHgUWZkEEWuls0Kz4=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   patches = [ ./patches/add_piper_tts-path.patch ];
 
-  strictDeps = true;
-
   buildInputs = [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
@@ -35,7 +33,7 @@ flutter347.buildFlutterApplication rec {
   meta = {
     description = "Piper text-to-speech voice manager for use with Speech Dispatcher";
     homepage = "https://github.com/Elleo/pied";
-    changelog = "https://github.com/Elleo/pied/releases/tag/${src.tag}";
+    changelog = "https://github.com/Elleo/pied/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "pied";
@@ -44,4 +42,4 @@ flutter347.buildFlutterApplication rec {
       lib.systems.inspect.patterns.isDarwin
     ];
   };
-}
+})
