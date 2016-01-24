From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl2 - make SDL2 pkg-config require x11, where appropriate
Date: Sun, 24 Jan 2016 03:57:32 +0000
Message-ID: <12586.patch.f5c68a9c98ce@nixpkgs.nixlore.dev>
In-Reply-To: <12586@nixpkgs.nixlore.dev>
References: <12586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12586/commits/f5c68a9c98cec4974eb3ce31bec259e32fbe135c
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 529c485930b3..29131303eebf 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -22,6 +22,7 @@ let
         ${if alsaSupport then "--with-alsa-prefix=${attrs.alsaLib}/lib" else ""}
         ${if (!x11Support) then "--without-x" else ""}
       '';
+  pkgConfigRequires = if (x11Support) then "x11" else "";
 in
 stdenv.mkDerivation rec {
   name = "SDL2-2.0.3";
@@ -35,6 +36,10 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = stdenv.lib.optionals x11Support [ xlibsWrapper libXrandr ] ++
     stdenv.lib.optional pulseaudioSupport libpulseaudio;
 
+  preConfigure = ''
+    substituteInPlace sdl2.pc.in --replace "Requires:" "Requires: ${pkgConfigRequires}"
+  '';
+
   buildInputs = [ pkgconfig audiofile ] ++
     stdenv.lib.optional openglSupport mesa ++
     stdenv.lib.optional alsaSupport alsaLib ++
