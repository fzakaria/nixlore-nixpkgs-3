From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmit: add missing mesa dependency
Date: Sun, 30 Aug 2015 14:41:04 +0000
Message-ID: <9560.patch.d0248462a69c@nixpkgs.nixlore.dev>
In-Reply-To: <9560@nixpkgs.nixlore.dev>
References: <9560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9560/commits/d0248462a69ce19231ad0445579e1ca73782b2f1
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build error seen in
http://hydra.nixos.org/build/25291508/nixlog/2
---
 pkgs/applications/audio/fmit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
index 84ec955de3f3..51ac4df4657c 100644
--- a/pkgs/applications/audio/fmit/default.nix
+++ b/pkgs/applications/audio/fmit/default.nix
@@ -1,6 +1,6 @@
 # FIXME: upgrading qt5Full (Qt 5.3) to qt5.{base,multimedia} (Qt 5.4) breaks
 # the default Qt audio capture source!
-{ stdenv, fetchFromGitHub, fftw, freeglut, qt5Full
+{ stdenv, fetchFromGitHub, fftw, freeglut, qt5Full, mesa
 , alsaSupport ? false, alsaLib ? null
 , jackSupport ? false, libjack2 ? null }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "gillesdegottex";
   };
 
-  buildInputs = [ fftw freeglut qt5Full ]
+  buildInputs = [ fftw freeglut qt5Full mesa ]
     ++ stdenv.lib.optional alsaSupport [ alsaLib ]
     ++ stdenv.lib.optional jackSupport [ libjack2 ];
 
