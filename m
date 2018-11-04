From: "Joel Rivera" <rivera@joel.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dockd: init at 1.21
Date: Sun, 04 Nov 2018 09:52:37 +0000
Message-ID: <49734.patch.0ca909c642bd@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734/commits/0ca909c642bdf31a81dec06834b8bba6804c341d
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dockd/CMakeLists.patch | 17 ++++++
 pkgs/applications/misc/dockd/crtc_h.patch     | 15 ++++++
 pkgs/applications/misc/dockd/default.nix      | 54 +++++++++++++++++++
 pkgs/applications/misc/dockd/hooks_cpp.patch  | 22 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 110 insertions(+)
 create mode 100644 pkgs/applications/misc/dockd/CMakeLists.patch
 create mode 100644 pkgs/applications/misc/dockd/crtc_h.patch
 create mode 100644 pkgs/applications/misc/dockd/default.nix
 create mode 100644 pkgs/applications/misc/dockd/hooks_cpp.patch

diff --git a/pkgs/applications/misc/dockd/CMakeLists.patch b/pkgs/applications/misc/dockd/CMakeLists.patch
new file mode 100644
index 000000000000..80e944437be9
--- /dev/null
+++ b/pkgs/applications/misc/dockd/CMakeLists.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 58756e2..df07ccc 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -23,9 +23,9 @@ target_link_libraries(${PROJECT_NAME} X11 Xrandr thinkpad)
+ install(TARGETS ${PROJECT_NAME}
+         RUNTIME DESTINATION bin)
+ 
+-install(FILES dockd.desktop DESTINATION /etc/xdg/autostart)
+-install(FILES dock.hook DESTINATION /etc/dockd)
+-install(FILES undock.hook DESTINATION /etc/dockd)
++install(FILES dockd.desktop DESTINATION $ENV{out}/etc/xdg/autostart)
++install(FILES dock.hook DESTINATION $ENV{out}/etc/dockd)
++install(FILES undock.hook DESTINATION $ENV{out}/etc/dockd)
+ 
+ set(CPACK_PACKAGE_VENDOR "Ognjen Galic")
+ set(CPACK_PACKAGE_VERSION_MAJOR 1)
diff --git a/pkgs/applications/misc/dockd/crtc_h.patch b/pkgs/applications/misc/dockd/crtc_h.patch
new file mode 100644
index 000000000000..5fb02270b579
--- /dev/null
+++ b/pkgs/applications/misc/dockd/crtc_h.patch
@@ -0,0 +1,15 @@
+diff --git a/crtc.h b/crtc.h
+index 2c56ad3..17782aa 100644
+--- a/crtc.h
++++ b/crtc.h
+@@ -8,8 +8,8 @@ using ThinkPad::Utilities::Ini::Ini;
+ using ThinkPad::Utilities::Ini::IniKeypair;
+ using ThinkPad::Utilities::Ini::IniSection;
+ 
+-#define CONFIG_LOCATION_DOCKED "/etc/dockd/docked.conf"
+-#define CONFIG_LOCATION_UNDOCKED "/etc/dockd/undocked.conf"
++#define CONFIG_LOCATION_DOCKED "@DOCKED_CONF_PATH@"
++#define CONFIG_LOCATION_UNDOCKED "@UNDOCKED_CONF_PATH@"
+ 
+ typedef struct _crtc {
+ 
diff --git a/pkgs/applications/misc/dockd/default.nix b/pkgs/applications/misc/dockd/default.nix
new file mode 100644
index 000000000000..e9012034847a
--- /dev/null
+++ b/pkgs/applications/misc/dockd/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, lib
+, fetchurl
+, cmake
+, libXrandr
+, libthinkpad
+, dockedConfPath ? "/etc/dockd/docked.conf"
+, undockedConfPath ? "/etc/dockd/undocked.conf"
+, dockHookPath ? "/etc/dockd/dock.hook"
+, undockHookPath ? "/etc/dockd/undock.hook"
+}:
+let
+  version = "1.21";
+in
+stdenv.mkDerivation rec {
+   name = "dockd-${ version }";
+   src = fetchurl {
+      url = "https://github.com/libthinkpad/dockd/archive/${ version }.tar.gz";
+      sha256 = "1r2h77zv4r52sdnv977ay3j9lljsd0sgzd0cxp4j3pynr276lspx";
+   };
+   buildInputs = [ libXrandr libthinkpad ];
+   nativeBuildInputs = [ cmake ];
+   # the current implementation has the location of the paths hard-coded
+   # in the source code, apply the patches to make be able to modify
+   # those paths when we build the package
+   patches = [ ./CMakeLists.patch ./crtc_h.patch ./hooks_cpp.patch ];
+   postPatch = ''
+     echo "Replacing DOCKED_CONF_PATH to ${ dockedConfPath }"
+     echo "Replacing UNDOCKED_CONF_PATH to ${ undockedConfPath }"
+     echo "Replacing DOCK_HOOK_PATH  to ${ dockHookPath }"
+     echo "Replacing UNDOCK_HOOK_PATH  to ${ undockHookPath }"
+     substituteInPlace crtc.h \
+       --subst-var-by DOCKED_CONF_PATH '${ dockedConfPath }' \
+       --subst-var-by UNDOCKED_CONF_PATH '${ undockedConfPath }'
+     substituteInPlace hooks.cpp \
+       --subst-var-by DOCK_HOOK_PATH '${ dockHookPath }' \
+       --subst-var-by UNDOCK_HOOK_PATH '${ undockHookPath }'
+   '';
+   postInstall = ''
+     rm -rf $out/etc/
+   '';
+   meta = with stdenv.lib; {
+     description = "A program that detects when your ThinkPad is added or removed from a dock";
+     longDescription = ''
+       A program that runs in the background and detects when your ThinkPad is added
+       or removed from a dock and it automatically switches output mode profiles
+       that you have configured before.
+     '';
+     homepage = https://github.com/libthinkpad/dockd;
+     license = [ licenses.bsd2 ];
+     maintainers = with maintainers; [ cyraxjoe ];
+     platforms = platforms.linux;
+   };
+}
diff --git a/pkgs/applications/misc/dockd/hooks_cpp.patch b/pkgs/applications/misc/dockd/hooks_cpp.patch
new file mode 100644
index 000000000000..d04b3c8d5aaa
--- /dev/null
+++ b/pkgs/applications/misc/dockd/hooks_cpp.patch
@@ -0,0 +1,22 @@
+diff --git a/hooks.cpp b/hooks.cpp
+index 2fddb6c..d137ad3 100644
+--- a/hooks.cpp
++++ b/hooks.cpp
+@@ -5,7 +5,7 @@
+ 
+ void Hooks::executeDockHook()
+ {
+-	int ret = system("/etc/dockd/dock.hook");
++	int ret = system("@DOCK_HOOK_PATH@");
+ 
+ 	if (ret == -1)
+ 		syslog(LOG_ERR, "Failed to execute dock hook");
+@@ -15,7 +15,7 @@ void Hooks::executeDockHook()
+ 
+ void Hooks::executeUndockHook()
+ {
+-	int ret = system("/etc/dockd/undock.hook");
++	int ret = system("@UNDOCK_HOOK_PATH@");
+ 
+ 	if (ret == -1)
+ 		syslog(LOG_ERR, "Failed to execute undock hook");
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21c1be1e0efc..c47b2496907d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -134,6 +134,8 @@ with pkgs;
 
   docker-ls = callPackage ../tools/misc/docker-ls { };
 
+  dockd = callPackage ../applications/misc/dockd { };
+
   dotfiles = callPackage ../applications/misc/dotfiles { };
 
   dotnetenv = callPackage ../build-support/dotnetenv {
