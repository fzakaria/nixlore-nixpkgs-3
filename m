From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 09:53:56 +0000
Message-ID: <44147.patch.6c5ee1f664e3@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147/commits/6c5ee1f664e3e9c6dd95a7ad9da09feb5685ef54
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index a6f7f55cad74..7219a43fc17d 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -92,7 +92,7 @@ in stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    patchShebangs ./TOOLS/
+    patchShebangs ./TOOLS/ version.sh
   '';
 
   NIX_LDFLAGS = optionalString x11Support "-lX11 -lXext "
@@ -156,7 +156,8 @@ in stdenv.mkDerivation rec {
       CoreFoundation libiconv Cocoa CoreAudio
     ]);
 
-  enableParallelBuilding = true;
+  # TODO: remove me when I found out where macOS failed
+  enableParallelBuilding = false;
 
   buildPhase = ''
     python3 ${waf} build
