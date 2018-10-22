From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] sway-beta: split out to separate file
Date: Mon, 22 Oct 2018 16:43:13 +0000
Message-ID: <48829.patch.02b5b6300236@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829/commits/02b5b6300236d348c8851449372d299d6c11de09
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sway/beta.nix             | 43 ++++++++++
 .../window-managers/sway/default.nix          | 83 +++++++------------
 2 files changed, 73 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/applications/window-managers/sway/beta.nix

diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
new file mode 100644
index 000000000000..db835b95c676
--- /dev/null
+++ b/pkgs/applications/window-managers/sway/beta.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub
+, meson, ninja
+, pkgconfig, asciidoc, libxslt, docbook_xsl
+, wayland, wlc, libxkbcommon, pcre, json_c, dbus
+, pango, cairo, libinput, libcap, pam, gdk_pixbuf, libpthreadstubs
+, libXdmcp, wlroots, wayland-protocols
+, buildDocs ? true
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "sway-beta";
+  version = "1.0-beta.1";
+
+  src = fetchFromGitHub {
+    owner = "swaywm";
+    repo = "sway";
+    rev = version;
+    sha256 = "0h9kgrg9mh2acks63z72bw3lwff32pf2nb4i7i5xhd9i6l4gfnqa";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig meson ninja
+  ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl ];
+
+  buildInputs = [
+    wayland wlc libxkbcommon pcre json_c dbus
+    pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
+    libXdmcp wlroots wayland-protocols
+  ];
+
+  enableParallelBuilding = true;
+
+  mesonFlags = "-Dsway-version=${version}";
+
+  meta = with stdenv.lib; {
+    description = "i3-compatible window manager for Wayland";
+    homepage    = http://swaywm.org;
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ primeos synthetica ]; # Trying to keep it up-to-date.
+  };
+}
diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 457e06228298..50614534f8e7 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -1,63 +1,40 @@
 { stdenv, fetchFromGitHub
-, cmake
-, meson, ninja
-, pkgconfig, asciidoc, libxslt, docbook_xsl
+, cmake, pkgconfig, asciidoc, libxslt, docbook_xsl
 , wayland, wlc, libxkbcommon, pcre, json_c, dbus
 , pango, cairo, libinput, libcap, pam, gdk_pixbuf, libpthreadstubs
-, libXdmcp, wlroots, wayland-protocols
+, libXdmcp
 , buildDocs ? true
 }:
 
-let
-  versions = {
-    sway = {
-      version = "0.15.2";
-      sha256 = "1p9j5gv85lsgj4z28qja07dqyvqk41w6mlaflvvm9yxafx477g5n";
-      cmakeBuild = true;
-    };
+stdenv.mkDerivation rec {
+  name = "sway-${version}";
+  version = "0.15.2";
 
-    sway-beta = {
-      version = "1.0-beta.1";
-      sha256 = "0h9kgrg9mh2acks63z72bw3lwff32pf2nb4i7i5xhd9i6l4gfnqa";
-      mesonBuild = true;
-    };
+  src = fetchFromGitHub {
+    owner = "swaywm";
+    repo = "sway";
+    rev = version;
+    sha256 = "1p9j5gv85lsgj4z28qja07dqyvqk41w6mlaflvvm9yxafx477g5n";
   };
 
-  common = pname: {version, sha256, cmakeBuild ? false, mesonBuild ? false}: stdenv.mkDerivation rec {
-    name = "${pname}-${version}";
-
-    src = fetchFromGitHub {
-      owner = "swaywm";
-      repo = "sway";
-      rev = version;
-      inherit sha256;
-    };
-
-    nativeBuildInputs = [
-      pkgconfig
-    ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl
-    ] ++ stdenv.lib.optional cmakeBuild [ cmake
-    ] ++ stdenv.lib.optional mesonBuild [ meson ninja git
-    ];
-
-
-    buildInputs = [
-      wayland wlc libxkbcommon pcre json_c dbus
-      pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
-      libXdmcp wlroots wayland-protocols
-    ];
-
-    enableParallelBuilding = true;
-
-    cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:";
-    mesonFlags = "-Dsway-version=${version}";
-
-    meta = with stdenv.lib; {
-      description = "i3-compatible window manager for Wayland";
-      homepage    = http://swaywm.org;
-      license     = licenses.mit;
-      platforms   = platforms.linux;
-      maintainers = with maintainers; [ primeos ]; # Trying to keep it up-to-date.
-    };
+  nativeBuildInputs = [
+    cmake pkgconfig
+  ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl ];
+  buildInputs = [
+    wayland wlc libxkbcommon pcre json_c dbus
+    pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
+    libXdmcp
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib";
+
+  meta = with stdenv.lib; {
+    description = "i3-compatible window manager for Wayland";
+    homepage    = http://swaywm.org;
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ primeos ]; # Trying to keep it up-to-date.
   };
-in stdenv.lib.mapAttrs common versions
+}
