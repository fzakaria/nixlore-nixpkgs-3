From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtscreen broken by qt wrapper changes
Date: Mon, 06 Apr 2020 20:56:50 +0000
Message-ID: <84511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84511
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Related to #65399, virtscreen needs to be updated to work with `wrapQtAppsHook`.  I've tried to do it myself based on the qutebrowser derivation but haven't been able to figure it out.

**To Reproduce**
Steps to reproduce the behavior:

```console
benley@mintaka:~/p/nixpkgs $ $(nix-build -A virtscreen)/bin/virtscreen 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

I've attempted to fix it like so:
```diff
diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
index 73a81fcff87..92760c2d112 100644
--- a/pkgs/tools/admin/virtscreen/default.nix
+++ b/pkgs/tools/admin/virtscreen/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, python3Packages, x11vnc, xrandr, libGL }:
+{ mkDerivationWith, stdenv, fetchFromGitHub, python3Packages, x11vnc, xrandr, libGL, wrapQtAppsHook }:
 
-python3Packages.buildPythonApplication rec {
+mkDerivationWith python3Packages.buildPythonApplication rec {
   pname = "virtscreen";
   version = "0.3.1";
 
@@ -16,6 +16,12 @@ python3Packages.buildPythonApplication rec {
     sha256 = "005qach6phz8w17k8kqmyd647c6jkfybczybxq0yxi5ik0s91a08";
   };
 
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ];
+
+  dontWrapQtApps = true;
+
   propagatedBuildInputs = with python3Packages; [
     netifaces
     pyqt5
@@ -30,6 +36,10 @@ python3Packages.buildPythonApplication rec {
       --replace "'GL'" "'${libGL}/lib/libGL${ext}'" \
   '';
 
+  postFixup = ''
+    wrapQtApp $out/bin/virtscreen "''${qtWrapperArgs[@]}"
+  '';
+
   meta = with stdenv.lib; {
     description = "Make your iPad/tablet/computer as a secondary monitor on Linux";
     homepage = https://github.com/kbumsik/VirtScreen;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 141ebac5f3b..ba2b64051a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21952,7 +21952,7 @@ in
 
   virtinst = callPackage ../applications/virtualization/virtinst {};
 
-  virtscreen = callPackage ../tools/admin/virtscreen {};
+  virtscreen = libsForQt5.callPackage ../tools/admin/virtscreen {};
 
   virtualbox = libsForQt5.callPackage ../applications/virtualization/virtualbox {
     stdenv = stdenv_32bit;
```

with the above patch applied it seems to get further but still doesn't quite work:

```console
benley@mintaka:~/p/nixpkgs $ $(nix-build -A virtscreen)/bin/virtscreen 
QQmlApplicationEngine failed to load component
file:///nix/store/xrjsj82hpnfbshy6k6br9jyvxbik82vc-virtscreen-0.3.1/lib/python3.7/site-packages/virtscreen/assets/main.qml:3 module "Qt.labs.platform" is not installed
```

along with those messages I get a dialog box that says "Failed to load QML":

![Screenshot from 2020-04-06 16-55-54](https://user-images.githubusercontent.com/1432730/78604246-7e862680-7827-11ea-9cde-5e5af79c3628.png)

I must be missing something here; can someone help me out?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84511
