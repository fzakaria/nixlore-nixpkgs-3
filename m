From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] sway-beta: move git to nativeBuildInputs
Date: Mon, 22 Oct 2018 16:43:11 +0000
Message-ID: <48829.patch.83a33c8bf20d@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829/commits/83a33c8bf20d32f7076db184d1d3bceb8d5964fe
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index e39dd0d4e2a0..a5e6ea021552 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -37,14 +37,14 @@ let
       pkgconfig
     ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl
     ] ++ stdenv.lib.optional cmakeBuild [ cmake
-    ] ++ stdenv.lib.optional mesonBuild [ meson ninja
+    ] ++ stdenv.lib.optional mesonBuild [ meson ninja git
     ];
 
 
     buildInputs = [
       wayland wlc libxkbcommon pcre json_c dbus
       pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
-      libXdmcp wlroots wayland-protocols git
+      libXdmcp wlroots wayland-protocols
     ];
 
     enableParallelBuilding = true;
