From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] new package: rofi
Date: Fri, 27 Feb 2015 14:22:23 +0000
Message-ID: <6588.patch.dd29e43add3e@nixpkgs.nixlore.dev>
In-Reply-To: <6588@nixpkgs.nixlore.dev>
References: <6588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6588/commits/dd29e43add3e4898460291c250eb48d5429d4779
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/rofi/default.nix

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
new file mode 100644
index 000000000000..74a2b8a896c3
--- /dev/null
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+, libX11, libXinerama, libXft, pango
+, i3Support ? false, i3
+}:
+
+stdenv.mkDerivation rec {
+  version = "0.15.1";
+  name = "rofi-${version}";
+
+  src = fetchFromGitHub {
+    repo = "rofi";
+    owner = "DaveDavenport";
+    rev = "${version}";
+    sha256 = "11fg85xg7mpw9vldmp163c9y398nvbilwqsl06ms0xbbmpyc2hgz";
+  };
+
+  buildInputs = [ libX11 libXinerama libXft pango autoreconfHook pkgconfig
+                ] ++ stdenv.lib.optional i3Support i3;
+
+  meta = {
+      description = "Window switcher, run dialog and dmenu replacement";
+      homepage = https://davedavenport.github.io/rofi;
+      license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b029cfdc4c5..04263eabfdbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11298,6 +11298,8 @@ let
     qt = qt4;
   });
 
+  rofi = callPackage ../applications/misc/rofi { };
+
   rsync = callPackage ../applications/networking/sync/rsync {
     enableACLs = !(stdenv.isDarwin || stdenv.isSunOS || stdenv.isFreeBSD);
     enableCopyDevicesPatch = (config.rsync.enableCopyDevicesPatch or false);
