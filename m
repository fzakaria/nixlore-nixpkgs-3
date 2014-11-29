From: "muflax" <mail@muflax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo: fix segfault until upstream does a new release
Date: Sat, 29 Nov 2014 07:34:55 +0000
Message-ID: <5175.patch.f6aefa002123@nixpkgs.nixlore.dev>
In-Reply-To: <5175@nixpkgs.nixlore.dev>
References: <5175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5175/commits/f6aefa002123bb6db7d0b0a05d01037edf7fdf3d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.14.0 segfaults during certain renders, notably Racket's build.
Upstream has a fix, but no release yet, so we include the patch manually
until then.
---
 .../cairo-1.14.0-tor-scan-converter.patch     | 33 +++++++++++++++++++
 pkgs/development/libraries/cairo/default.nix  |  6 +++-
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/cairo/cairo-1.14.0-tor-scan-converter.patch

diff --git a/pkgs/development/libraries/cairo/cairo-1.14.0-tor-scan-converter.patch b/pkgs/development/libraries/cairo/cairo-1.14.0-tor-scan-converter.patch
new file mode 100644
index 000000000000..8f0b23783811
--- /dev/null
+++ b/pkgs/development/libraries/cairo/cairo-1.14.0-tor-scan-converter.patch
@@ -0,0 +1,33 @@
+From 2de69581c28bf115852037ca41eba13cb7335976 Mon Sep 17 00:00:00 2001
+From: Massimo Valentini <mvalentini@src.gnome.org>
+Date: Sun, 19 Oct 2014 09:19:10 +0200
+Subject: tor-scan-converter: can't do_fullrow when intersection in row +
+ 0.5subrow
+
+the active edges list must be left sorted at the next possible use
+and since full_row does not deal with intersections it is not usable
+when there is an intersection in the top half of the next row first
+subrow
+
+Reported-and-tested-by: Matthew Leach
+Bugzilla: https://bugs.freedesktop.org/show_bug.cgi?id=85151
+Reviewed-by: Chris Wilson <chris@chris-wilson.co.uk>
+
+diff --git a/src/cairo-tor-scan-converter.c b/src/cairo-tor-scan-converter.c
+index 4adcafb..14922d0 100644
+--- a/src/cairo-tor-scan-converter.c
++++ b/src/cairo-tor-scan-converter.c
+@@ -1167,8 +1167,8 @@ can_do_full_row (struct active_list *active)
+ 
+ 	if (e->dy) {
+ 	    struct quorem x = e->x;
+-	    x.quo += e->dxdy_full.quo - e->dxdy.quo/2;
+-	    x.rem += e->dxdy_full.rem - e->dxdy.rem/2;
++	    x.quo += e->dxdy_full.quo;
++	    x.rem += e->dxdy_full.rem;
+ 	    if (x.rem < 0) {
+ 		x.quo--;
+ 		x.rem += e->dy;
+-- 
+cgit v0.10.2
+
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index dd73858c3fc2..466119d0e82e 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
     ++ optionals glSupport [ mesa_noglu ]
     ;
 
+  # 1.14.0 has a segfaulting bug that breaks e.g. Racket's build, so we include
+  # the bugfix commit until cairo gets a new release
+  patches = [ ./cairo-1.14.0-tor-scan-converter.patch ];
+
   configureFlags = [ "--enable-tee" ]
     ++ optional xcbSupport "--enable-xcb"
     ++ optional glSupport "--enable-gl"
@@ -42,7 +46,7 @@ stdenv.mkDerivation rec {
             cat "$i" | sed -es/-ldl//g > t
             mv t "$i"
           done
-       '') 
+       '')
        +
     ''
     # Work around broken `Requires.private' that prevents Freetype
