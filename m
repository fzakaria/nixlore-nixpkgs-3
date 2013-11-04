From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2: clean configure flags.
Date: Mon, 04 Nov 2013 21:04:27 +0000
Message-ID: <1171.patch.b551f8bced96@nixpkgs.nixlore.dev>
In-Reply-To: <1171@nixpkgs.nixlore.dev>
References: <1171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1171/commits/b551f8bced96fa069d41007faf5a9eb6f5974e92
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed some flags that are no longer present, one that was redundant
(default value) and added a comment regarding why enable-static is there.
---
 pkgs/development/libraries/SDL2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 79522dbf2cb8..8da6fefd1aa4 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -15,10 +15,11 @@ assert alsaSupport -> alsaLib != null;
 assert pulseaudioSupport -> pulseaudio != null;
 
 let
+  # force enable-static, to workaround this bug:
+  # https://bugzilla.libsdl.org/show_bug.cgi?id=1431
   configureFlagsFun = attrs: ''
-        --disable-oss --disable-video-x11-xme
-        --disable-x11-shared --disable-alsa-shared --enable-rpath --disable-pulseaudio-shared
-        --disable-osmesa-shared --enable-static
+        --enable-static --disable-oss --disable-x11-shared
+        --disable-pulseaudio-shared --disable-alsa-shared
         ${if alsaSupport then "--with-alsa-prefix=${attrs.alsaLib}/lib" else ""}
       '';
 in
