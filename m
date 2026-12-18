From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrgb: fix autostart path for xdg-autostart file
Date: Fri, 18 Dec 2026 20:09:43 +0000
Message-ID: <604378.patch.dca188349698@nixpkgs.nixlore.dev>
In-Reply-To: <604378@nixpkgs.nixlore.dev>
References: <604378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604378/commits/dca188349698f79110aa93759147a93e8f7cd877
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when creating xdg-autostart file, openrgb resolved /proc/self/exe path which pointed to the unwrapped binary, causing it to launch without plugins or qt wrap
---
 pkgs/by-name/op/openrgb/autostart-path.patch | 23 ++++++++++++++++++++
 pkgs/by-name/op/openrgb/package.nix          |  8 +++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/op/openrgb/autostart-path.patch

diff --git a/pkgs/by-name/op/openrgb/autostart-path.patch b/pkgs/by-name/op/openrgb/autostart-path.patch
new file mode 100644
index 000000000000..08b11a98cc0f
--- /dev/null
+++ b/pkgs/by-name/op/openrgb/autostart-path.patch
@@ -0,0 +1,23 @@
+diff --git a/AutoStart/AutoStart-Linux.cpp b/AutoStart/AutoStart-Linux.cpp
+index 1a4829e..b989e24 100644
+--- a/AutoStart/AutoStart-Linux.cpp
++++ b/AutoStart/AutoStart-Linux.cpp
+@@ -119,6 +119,18 @@ bool AutoStart::IsAutoStartEnabled()
+ 
+ std::string AutoStart::GetExePath()
+ {
++    /*---------------------------------------------------------*\
++    | Get the executable path from the environment              |
++    |                                                           |
++    | Allow setting an executable path during runtime,          |
++    | e.g. by Nixpkgs' wrappers.                                |
++    \*---------------------------------------------------------*/
++    const char* exe_override = getenv("OPENRGB_AUTOSTART_EXE");
++
++    if(exe_override != NULL && exe_override[0] != '\0')
++    {
++        return(std::string(exe_override));
++    }
+     /*-----------------------------------------------------*\
+     | When running from an AppImage, the AppImage runtime   |
+     | sets the APPIMAGE environment variable to the path of |
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 7af5902a029f..0d9ead8962d3 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./system-plugins-env.patch
+    # allow setting env var to override autostart path
+    # for xdg-autostart file
+    ./autostart-path.patch
   ];
 
   nativeBuildInputs = [
@@ -86,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
     "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
   ];
 
+  # fix the autostart path to point to the wrapped binary instead of the original binary
+  preFixup = ''
+    qtWrapperArgs+=(--set OPENRGB_AUTOSTART_EXE "openrgb")
+  '';
+
   passthru.withPlugins =
     plugins:
     symlinkJoin {
