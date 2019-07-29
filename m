From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kitty: libcanberra is not needed on darwin
Date: Mon, 29 Jul 2019 08:45:46 +0000
Message-ID: <65546.patch.0283abb4e842@nixpkgs.nixlore.dev>
In-Reply-To: <65546@nixpkgs.nixlore.dev>
References: <65546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65546/commits/0283abb4e84261ad9e4f6ce16933246b6d7f246d
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kitty/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index a3841989123e..01f33cd5b121 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -33,7 +33,6 @@ buildPythonApplication rec {
 
   buildInputs = [
     harfbuzz
-    libcanberra
     ncurses
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     Cocoa
@@ -46,7 +45,7 @@ buildPythonApplication rec {
     python3
     zlib
   ] ++ stdenv.lib.optionals stdenv.isLinux [
-    fontconfig glfw libunistring libX11
+    fontconfig glfw libunistring libcanberra libX11
     libXrandr libXinerama libXcursor libxkbcommon libXi libXext
     wayland-protocols wayland dbus
   ];
