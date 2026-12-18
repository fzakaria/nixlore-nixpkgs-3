From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrgb: fix autostart path for xdg-autostart file
Date: Fri, 18 Dec 2026 20:09:43 +0000
Message-ID: <604378.patch.639b72161c5c@nixpkgs.nixlore.dev>
In-Reply-To: <604378@nixpkgs.nixlore.dev>
References: <604378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604378/commits/639b72161c5c882cb733dc4d9aebdfa8a3751a70
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when creating xdg-autostart file, openrgb resolved /proc/self/exe path which pointed to the unwrapped binary, causing it to launch without plugins or qt wrap
---
 pkgs/by-name/op/openrgb/autostart-path.patch | 12 ++++++++++++
 pkgs/by-name/op/openrgb/package.nix          |  3 +++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/op/openrgb/autostart-path.patch

diff --git a/pkgs/by-name/op/openrgb/autostart-path.patch b/pkgs/by-name/op/openrgb/autostart-path.patch
new file mode 100644
index 000000000000..a799025baf5e
--- /dev/null
+++ b/pkgs/by-name/op/openrgb/autostart-path.patch
@@ -0,0 +1,12 @@
+diff --git a/AutoStart/AutoStart-Linux.cpp b/AutoStart/AutoStart-Linux.cpp
+index 1a4829e..b989e24 100644
+--- a/AutoStart/AutoStart-Linux.cpp
++++ b/AutoStart/AutoStart-Linux.cpp
+@@ -119,6 +119,7 @@ bool AutoStart::IsAutoStartEnabled()
+ 
+ std::string AutoStart::GetExePath()
+ {
++    return("openrgb");
+     /*-----------------------------------------------------*\
+     | When running from an AppImage, the AppImage runtime   |
+     | sets the APPIMAGE environment variable to the path of |
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 7af5902a029f..f295e80fc6a2 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./system-plugins-env.patch
+    # Fix autostart path to use the binary name
+    # instead of nix store unwrapped path
+    ./autostart-path.patch
   ];
 
   nativeBuildInputs = [
