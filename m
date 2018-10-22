From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] sway-beta: init at 1.0-beta1
Date: Mon, 22 Oct 2018 16:43:10 +0000
Message-ID: <48829.patch.d5a4ed77f27c@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829/commits/d5a4ed77f27c8bf6a54a7d2b96e7da5749e774f0
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sway/default.nix          | 82 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 55 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 50614534f8e7..e39dd0d4e2a0 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -1,40 +1,62 @@
 { stdenv, fetchFromGitHub
-, cmake, pkgconfig, asciidoc, libxslt, docbook_xsl
+, cmake
+, meson, ninja
+, pkgconfig, asciidoc, libxslt, docbook_xsl
 , wayland, wlc, libxkbcommon, pcre, json_c, dbus
 , pango, cairo, libinput, libcap, pam, gdk_pixbuf, libpthreadstubs
-, libXdmcp
+, libXdmcp, wlroots, wayland-protocols, git
 , buildDocs ? true
 }:
 
-stdenv.mkDerivation rec {
-  name = "sway-${version}";
-  version = "0.15.2";
+let
+  versions = {
+    sway = {
+      version = "0.15.2";
+      sha256 = "1p9j5gv85lsgj4z28qja07dqyvqk41w6mlaflvvm9yxafx477g5n";
+      cmakeBuild = true;
+    };
 
-  src = fetchFromGitHub {
-    owner = "swaywm";
-    repo = "sway";
-    rev = version;
-    sha256 = "1p9j5gv85lsgj4z28qja07dqyvqk41w6mlaflvvm9yxafx477g5n";
+    sway-beta = {
+      version = "1.0-beta.1";
+      sha256 = "0h9kgrg9mh2acks63z72bw3lwff32pf2nb4i7i5xhd9i6l4gfnqa";
+      mesonBuild = true;
+    };
   };
 
-  nativeBuildInputs = [
-    cmake pkgconfig
-  ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl ];
-  buildInputs = [
-    wayland wlc libxkbcommon pcre json_c dbus
-    pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
-    libXdmcp
-  ];
-
-  enableParallelBuilding = true;
-
-  cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib";
-
-  meta = with stdenv.lib; {
-    description = "i3-compatible window manager for Wayland";
-    homepage    = http://swaywm.org;
-    license     = licenses.mit;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ primeos ]; # Trying to keep it up-to-date.
+  common = pname: {version, sha256, cmakeBuild ? false, mesonBuild ? false}: stdenv.mkDerivation rec {
+    name = "${pname}-${version}";
+
+    src = fetchFromGitHub {
+      owner = "swaywm";
+      repo = "sway";
+      rev = version;
+      inherit sha256;
+    };
+
+    nativeBuildInputs = [
+      pkgconfig
+    ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl
+    ] ++ stdenv.lib.optional cmakeBuild [ cmake
+    ] ++ stdenv.lib.optional mesonBuild [ meson ninja
+    ];
+
+
+    buildInputs = [
+      wayland wlc libxkbcommon pcre json_c dbus
+      pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
+      libXdmcp wlroots wayland-protocols git
+    ];
+
+    enableParallelBuilding = true;
+
+    cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:";
+
+    meta = with stdenv.lib; {
+      description = "i3-compatible window manager for Wayland";
+      homepage    = http://swaywm.org;
+      license     = licenses.mit;
+      platforms   = platforms.linux;
+      maintainers = with maintainers; [ primeos ]; # Trying to keep it up-to-date.
+    };
   };
-}
+in stdenv.lib.mapAttrs common versions
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07068cc29173..b8ed0c32b294 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17190,7 +17190,9 @@ with pkgs;
   wlroots = callPackage ../development/libraries/wlroots { };
   rootston = wlroots.bin;
   orbment = callPackage ../applications/window-managers/orbment { };
-  sway = callPackage ../applications/window-managers/sway { };
+  swayPkgs = callPackage ../applications/window-managers/sway { };
+
+  inherit (swayPkgs) sway sway-beta;
 
   velox = callPackage ../applications/window-managers/velox {
     stConf = config.st.conf or null;
