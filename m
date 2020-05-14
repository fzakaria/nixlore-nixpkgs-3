From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] tdm: replace p7zip with libarchive
Date: Thu, 14 May 2020 18:56:06 +0000
Message-ID: <87837.patch.78326e7e4526@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/78326e7e45263e440e3a1beb2f91250e2180ce24
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/tdm/default.nix b/pkgs/games/tdm/default.nix
index 32f91f598684..5bcec58e6529 100644
--- a/pkgs/games/tdm/default.nix
+++ b/pkgs/games/tdm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, binutils-unwrapped, scons, gnum4, p7zip, glibc_multi, mesa
+{ stdenv, fetchurl, binutils-unwrapped, scons, gnum4, libarchive, glibc_multi, mesa
 , xorg, libGLU, libGL, openal
 , lib, makeWrapper, makeDesktopItem }:
 
@@ -24,7 +24,7 @@ in stdenv.mkDerivation {
     sha256 = "17wdpip8zvm2njz0xrf7xcxl73hnsc6i83zj18kn8rnjkpy50dd6";
   };
   nativeBuildInputs = [
-    p7zip scons.py2 gnum4 makeWrapper
+    scons.py2 gnum4 makeWrapper
   ];
   buildInputs = [
     glibc_multi mesa.dev xorg.libX11.dev openal
@@ -32,7 +32,7 @@ in stdenv.mkDerivation {
     libGL libGLU
   ];
   unpackPhase = ''
-    7z x $src
+    ${libarchive}/bin/bsdtar -xf $src
   '';
 
   # I'm pretty sure there's a better way to build 2 targets than a random hook
