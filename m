From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] android-udev-rules: move from package to hardware.enableAllUdevRules
Date: Fri, 20 Sep 2019 21:22:15 +0000
Message-ID: <69168.patch.ce05f6083840@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/ce05f60838402850dbea47a8c016f3487af39b55
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-udev-rules.nix     |  5 +++-
 .../udev-rules/android-udev-rules.nix         | 29 +++++++++++++++++++
 nixos/modules/programs/adb.nix                |  2 +-
 .../linux/android-udev-rules/default.nix      | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 34 insertions(+), 33 deletions(-)
 create mode 100644 nixos/modules/hardware/udev-rules/android-udev-rules.nix
 delete mode 100644 pkgs/os-specific/linux/android-udev-rules/default.nix

diff --git a/nixos/modules/hardware/all-udev-rules.nix b/nixos/modules/hardware/all-udev-rules.nix
index 777a82a7ff05..821807738560 100644
--- a/nixos/modules/hardware/all-udev-rules.nix
+++ b/nixos/modules/hardware/all-udev-rules.nix
@@ -2,7 +2,10 @@
 
 with lib;
 
-{
+let
+  android-udev-rules = pkgs.callPackage ./udev-rules/android-udev-rules.nix {};
+
+in {
 
   ###### interface
 
diff --git a/nixos/modules/hardware/udev-rules/android-udev-rules.nix b/nixos/modules/hardware/udev-rules/android-udev-rules.nix
new file mode 100644
index 000000000000..aed0ed374a78
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/android-udev-rules.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub }:
+
+## Usage
+# In NixOS, simply add this package to services.udev.packages:
+#   services.udev.packages = [ pkgs.android-udev-rules ];
+
+stdenv.mkDerivation rec {
+  pname = "android-udev-rules";
+  version = "20190315";
+
+  src = fetchFromGitHub {
+    owner = "M0Rf30";
+    repo = "android-udev-rules";
+    rev = version;
+    sha256 = "1w8zkww3cj6yzcsfzwvj1gkf4dfflhp1vd9fixnmlbm43kwkqrdr";
+  };
+
+  installPhase = ''
+    install -D 51-android.rules $out/lib/udev/rules.d/51-android.rules
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/M0Rf30/android-udev-rules;
+    description = "Android udev rules list aimed to be the most comprehensive on the net";
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/nixos/modules/programs/adb.nix b/nixos/modules/programs/adb.nix
index 250d8c252a3b..73c432068dcd 100644
--- a/nixos/modules/programs/adb.nix
+++ b/nixos/modules/programs/adb.nix
@@ -22,7 +22,7 @@ with lib;
 
   ###### implementation
   config = mkIf config.programs.adb.enable {
-    services.udev.packages = [ pkgs.android-udev-rules ];
+    hardware.enableAllUdevRules = true;
     environment.systemPackages = [ pkgs.androidenv.androidPkgs_9_0.platform-tools ];
     users.groups.adbusers = {};
   };
diff --git a/pkgs/os-specific/linux/android-udev-rules/default.nix b/pkgs/os-specific/linux/android-udev-rules/default.nix
deleted file mode 100644
index aed0ed374a78..000000000000
--- a/pkgs/os-specific/linux/android-udev-rules/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub }:
-
-## Usage
-# In NixOS, simply add this package to services.udev.packages:
-#   services.udev.packages = [ pkgs.android-udev-rules ];
-
-stdenv.mkDerivation rec {
-  pname = "android-udev-rules";
-  version = "20190315";
-
-  src = fetchFromGitHub {
-    owner = "M0Rf30";
-    repo = "android-udev-rules";
-    rev = version;
-    sha256 = "1w8zkww3cj6yzcsfzwvj1gkf4dfflhp1vd9fixnmlbm43kwkqrdr";
-  };
-
-  installPhase = ''
-    install -D 51-android.rules $out/lib/udev/rules.d/51-android.rules
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/M0Rf30/android-udev-rules;
-    description = "Android udev rules list aimed to be the most comprehensive on the net";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77ba45ad25d8..9e8d985ad883 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16547,8 +16547,6 @@ in
 
   andika = callPackage ../data/fonts/andika { };
 
-  android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
-
   ankacoder = callPackage ../data/fonts/ankacoder { };
   ankacoder-condensed = callPackage ../data/fonts/ankacoder/condensed.nix { };
 
