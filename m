From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sublime3-dev: Init at 3160
Date: Tue, 03 Apr 2018 12:05:40 +0000
Message-ID: <38383.patch.3a2149f999f6@nixpkgs.nixlore.dev>
In-Reply-To: <38383@nixpkgs.nixlore.dev>
References: <38383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38383/commits/3a2149f999f65cad501fc8687099a23f1c2dad84
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime3-dev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime3-dev/default.nix b/pkgs/applications/editors/sublime3-dev/default.nix
index 360bd4c324f9..e1fc78e77318 100644
--- a/pkgs/applications/editors/sublime3-dev/default.nix
+++ b/pkgs/applications/editors/sublime3-dev/default.nix
@@ -6,7 +6,7 @@ assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 assert gksuSupport -> gksu != null;
 
 let
-  build = "3136";
+  build = "3160";
   libPath = stdenv.lib.makeLibraryPath [glib xorg.libX11 gtk2 cairo pango];
   redirects = [ "/usr/bin/pkexec=${pkexecPath}" ]
     ++ stdenv.lib.optional gksuSupport "/usr/bin/gksudo=${gksu}/bin/gksudo";
@@ -20,13 +20,13 @@ in let
         fetchurl {
           name = "sublimetext-${build}.tar.bz2";
           url = "https://download.sublimetext.com/sublime_text_3_build_${build}_x32.tar.bz2";
-          sha256 = "9cbcbecd91b7b90943326ccf76d4662a086973a00e7a18d9bf4444547675473f";
+          sha256 = "0vib7d6g47pxkr41isarig985l2msgal6ad9b9qx497aa8v031r5";
         }
       else
         fetchurl {
           name = "sublimetext-${build}.tar.bz2";
           url = "https://download.sublimetext.com/sublime_text_3_build_${build}_x64.tar.bz2";
-          sha256 = "3aedefbf43e8d1e0845d71f32e6d7a8c235c2b818c06bab2bf704adaabce110e";
+          sha256 = "0dy2w3crb1079w1n3pj37hy4qklvblrl742nrd3n4c7rzmzsg71b";
         };
 
     dontStrip = true;
