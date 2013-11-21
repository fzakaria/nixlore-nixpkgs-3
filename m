From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add alienfx. This might be unstable. Please send me any suggestions.
Date: Thu, 21 Nov 2013 04:39:48 +0000
Message-ID: <1255.patch.995efcc64fdd@nixpkgs.nixlore.dev>
In-Reply-To: <1255@nixpkgs.nixlore.dev>
References: <1255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1255/commits/995efcc64fddcd811ed0845a03b8633fc327e272
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alienfx/default.nix | 27 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/os-specific/linux/alienfx/default.nix

diff --git a/pkgs/os-specific/linux/alienfx/default.nix b/pkgs/os-specific/linux/alienfx/default.nix
new file mode 100644
index 000000000000..7f303aaf4f98
--- /dev/null
+++ b/pkgs/os-specific/linux/alienfx/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, libusb1, fetchgit }:
+
+
+let
+  rev = "85ee5eeaca59a1c92659c3f49b148b0447d78f16";
+in
+
+  stdenv.mkDerivation {
+    name = "alienfx-1.0.0";
+    src = fetchgit {
+      inherit rev;
+      url = https://github.com/tibz/alienfx.git;
+
+      sha256 = "47501a3b4e08d39edee4cd829ae24259a7e740b9798db76b846fa872989f8fb1";
+      };
+
+    buildInputs = [ libusb1 ];
+# This might only work for 64-bit.
+    buildPhase = ''
+g++ -lusb-1.0 -o alienfx alienfx.cpp
+'';
+# This is a total hack. Please let me know the proper way to do this.
+    installPhase = ''
+mkdir -p $out/bin
+install -m 4755 alienfx $out/bin/alienfx
+'';
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a6c2cd289f3..9b02099c9c5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6454,6 +6454,8 @@ let
 
   acpitool = callPackage ../os-specific/linux/acpitool { };
 
+  alienfx = callPackage ../os-specific/linux/alienfx { };
+
   alsaLib = callPackage ../os-specific/linux/alsa-lib { };
 
   alsaPlugins = callPackage ../os-specific/linux/alsa-plugins {
