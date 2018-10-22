From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] sway-beta: use version string from predetermined version
Date: Mon, 22 Oct 2018 16:43:12 +0000
Message-ID: <48829.patch.7307d8007d0c@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829/commits/7307d8007d0c0079bcde64e232a6a7f12a19d73e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index a5e6ea021552..457e06228298 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -4,7 +4,7 @@
 , pkgconfig, asciidoc, libxslt, docbook_xsl
 , wayland, wlc, libxkbcommon, pcre, json_c, dbus
 , pango, cairo, libinput, libcap, pam, gdk_pixbuf, libpthreadstubs
-, libXdmcp, wlroots, wayland-protocols, git
+, libXdmcp, wlroots, wayland-protocols
 , buildDocs ? true
 }:
 
@@ -50,6 +50,7 @@ let
     enableParallelBuilding = true;
 
     cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:";
+    mesonFlags = "-Dsway-version=${version}";
 
     meta = with stdenv.lib; {
       description = "i3-compatible window manager for Wayland";
