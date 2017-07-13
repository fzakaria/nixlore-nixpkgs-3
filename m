From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio-preview: init at 3.0.0.5 canary 6
Date: Thu, 13 Jul 2017 09:49:32 +0000
Message-ID: <27354.patch.9ab69a341682@nixpkgs.nixlore.dev>
In-Reply-To: <27354@nixpkgs.nixlore.dev>
References: <27354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27354/commits/9ab69a3416820df4b499e9a9fe0eb347985fd0c8
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `androidStudioPackages` attribute containing both
the `stable` and `preview` channels.
Changed the attribute `andorid-studio` to point to
  `androidStudioPackages.stable`
Added the attribute `andorid-studio-preview` pointing to
  `androidStudioPackages.preview`

I have tested this package using the new koltin support,
no issues found yet.
---
 .../editors/android-studio/common.nix         | 114 ++++++++++++++++
 .../editors/android-studio/default.nix        | 127 ------------------
 .../editors/android-studio/packages.nix       |  46 +++++++
 pkgs/top-level/all-packages.nix               |   8 +-
 4 files changed, 163 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/applications/editors/android-studio/common.nix
 delete mode 100644 pkgs/applications/editors/android-studio/default.nix
 create mode 100644 pkgs/applications/editors/android-studio/packages.nix

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
new file mode 100644
index 000000000000..e74d04218f48
--- /dev/null
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -0,0 +1,114 @@
+{ pname, version, build, src, meta }:
+{ bash
+, buildFHSUserEnv
+, coreutils
+, fetchurl
+, findutils
+, file
+, git
+, glxinfo
+, gnugrep
+, gnutar
+, gzip
+, fontconfig
+, freetype
+, libpulseaudio
+, libX11
+, libXext
+, libXi
+, libXrandr
+, libXrender
+, libXtst
+, makeWrapper
+, pciutils
+, pkgsi686Linux
+, setxkbmap
+, stdenv
+, unzip
+, which
+, writeTextFile
+, xkeyboard_config
+, zlib
+, fontsConf
+}:
+
+let
+  androidStudio = stdenv.mkDerivation {
+    inherit src meta;
+    name = "${pname}";
+    buildInputs = [
+      makeWrapper
+      unzip
+    ];
+    installPhase = ''
+      cp -r . $out
+      wrapProgram $out/bin/studio.sh \
+        --set PATH "${stdenv.lib.makeBinPath [
+
+          # Checked in studio.sh
+          coreutils
+          findutils
+          gnugrep
+          which
+
+          # For Android emulator
+          file
+          glxinfo
+          pciutils
+          setxkbmap
+
+          # Used during setup wizard
+          gnutar
+          gzip
+
+          # Runtime stuff
+          git
+
+        ]}" \
+        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
+
+          # Crash at startup without these
+          fontconfig
+          freetype
+          libXext
+          libXi
+          libXrender
+          libXtst
+
+          # Gradle wants libstdc++.so.6
+          stdenv.cc.cc.lib
+          # mksdcard wants 32 bit libstdc++.so.6
+          pkgsi686Linux.stdenv.cc.cc.lib
+
+          # aapt wants libz.so.1
+          zlib
+          pkgsi686Linux.zlib
+          # Support multiple monitors
+          libXrandr
+
+          # For Android emulator
+          libpulseaudio
+          libX11
+
+        ]}" \
+        --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
+        --set FONTCONFIG_FILE ${fontsConf}
+    '';
+  };
+
+  # Android Studio downloads prebuilt binaries as part of the SDK. These tools
+  # (e.g. `mksdcard`) have `/lib/ld-linux.so.2` set as the interpreter. An FHS
+  # environment is used as a work around for that.
+  fhsEnv = buildFHSUserEnv {
+    name = "${pname}-fhs-env";
+  };
+
+in writeTextFile {
+  name = "${pname}-${version}";
+  destination = "/bin/${pname}";
+  executable = true;
+  text = ''
+    #!${bash}/bin/bash
+    ${fhsEnv}/bin/${pname}-fhs-env ${androidStudio}/bin/studio.sh
+  '';
+}
diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
deleted file mode 100644
index 0ba89099eb3d..000000000000
--- a/pkgs/applications/editors/android-studio/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{ bash
-, buildFHSUserEnv
-, coreutils
-, fetchurl
-, findutils
-, file
-, git
-, glxinfo
-, gnugrep
-, gnutar
-, gzip
-, fontconfig
-, freetype
-, libpulseaudio
-, libX11
-, libXext
-, libXi
-, libXrandr
-, libXrender
-, libXtst
-, makeWrapper
-, pciutils
-, pkgsi686Linux
-, setxkbmap
-, stdenv
-, unzip
-, which
-, writeTextFile
-, xkeyboard_config
-, zlib
-, fontsConf
-}:
-
-let
-
-  version = "2.3.3.0";
-  build = "162.4069837";
-
-  androidStudio = stdenv.mkDerivation {
-    name = "android-studio";
-    buildInputs = [
-      makeWrapper
-      unzip
-    ];
-    installPhase = ''
-      cp -r . $out
-      wrapProgram $out/bin/studio.sh \
-        --set PATH "${stdenv.lib.makeBinPath [
-
-          # Checked in studio.sh
-          coreutils
-          findutils
-          gnugrep
-          which
-
-          # For Android emulator
-          file
-          glxinfo
-          pciutils
-          setxkbmap
-
-          # Used during setup wizard
-          gnutar
-          gzip
-
-          # Runtime stuff
-          git
-
-        ]}" \
-        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
-
-          # Crash at startup without these
-          fontconfig
-          freetype
-          libXext
-          libXi
-          libXrender
-          libXtst
-
-          # Gradle wants libstdc++.so.6
-          stdenv.cc.cc.lib
-          # mksdcard wants 32 bit libstdc++.so.6
-          pkgsi686Linux.stdenv.cc.cc.lib
-
-          # aapt wants libz.so.1
-          zlib
-          pkgsi686Linux.zlib
-          # Support multiple monitors
-          libXrandr
-
-          # For Android emulator
-          libpulseaudio
-          libX11
-
-        ]}" \
-        --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
-        --set FONTCONFIG_FILE ${fontsConf}
-    '';
-    src = fetchurl {
-      url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/android-studio-ide-${build}-linux.zip";
-      sha256 = "0zzis9m2xp44xwkj0zvcqw5rh3iyd3finyi5nqhgira1fkacz0qk";
-    };
-    meta = with stdenv.lib; {
-      description = "The Official IDE for Android";
-      homepage = https://developer.android.com/studio/index.html;
-      license = licenses.asl20;
-      platforms = [ "x86_64-linux" ];
-      maintainers = with maintainers; [ primeos ];
-    };
-  };
-
-  # Android Studio downloads prebuilt binaries as part of the SDK. These tools
-  # (e.g. `mksdcard`) have `/lib/ld-linux.so.2` set as the interpreter. An FHS
-  # environment is used as a work around for that.
-  fhsEnv = buildFHSUserEnv {
-    name = "android-studio-fhs-env";
-  };
-
-in writeTextFile {
-  name = "android-studio-${version}";
-  destination = "/bin/android-studio";
-  executable = true;
-  text = ''
-    #!${bash}/bin/bash
-    ${fhsEnv}/bin/android-studio-fhs-env ${androidStudio}/bin/studio.sh
-  '';
-}
diff --git a/pkgs/applications/editors/android-studio/packages.nix b/pkgs/applications/editors/android-studio/packages.nix
new file mode 100644
index 000000000000..cf7173934bb4
--- /dev/null
+++ b/pkgs/applications/editors/android-studio/packages.nix
@@ -0,0 +1,46 @@
+{  stdenv, callPackage, fetchurl, makeFontsConf }:
+let
+  mkStudio = opts: callPackage (import ./common.nix opts);
+in rec {
+  stable = mkStudio rec {
+    pname = "android-studio";
+    version = "2.3.3.0";
+    build = "162.4069837";
+
+    src = fetchurl {
+      url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/android-studio-ide-${build}-linux.zip";
+      sha256 = "0zzis9m2xp44xwkj0zvcqw5rh3iyd3finyi5nqhgira1fkacz0qk";
+    };
+
+    meta = with stdenv.lib; {
+      description = "The Official IDE for Android";
+      homepage = https://developer.android.com/studio/index.html;
+      license = licenses.asl20;
+      platforms = [ "x86_64-linux" ];
+      maintainers = with maintainers; [ primeos ];
+    };
+  } {
+    fontsConf = makeFontsConf {
+      fontDirectories = [];
+    };
+  };
+
+  preview = mkStudio rec {
+    pname = "android-studio-preview";
+    version = "3.0.0.5";
+    build = "171.4163606";
+
+    src = fetchurl {
+      url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/android-studio-ide-${build}-linux.zip";
+      sha256 = "1gxnpw4jf3iic9d47sjbndpysq8kk8pgnb8l7azkc2rba5cj8skg";
+    };
+
+    meta = stable.meta // {
+      homepage = https://developer.android.com/studio/preview/index.html;
+    };
+  } {
+    fontsConf = makeFontsConf {
+      fontDirectories = [];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7533ff00e22..7c8386ffbc65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13253,11 +13253,9 @@ with pkgs;
 
   amsn = callPackage ../applications/networking/instant-messengers/amsn { };
 
-  android-studio = callPackage ../applications/editors/android-studio {
-    fontsConf = makeFontsConf {
-      fontDirectories = [];
-    };
-  };
+  androidStudioPackages = callPackage ../applications/editors/android-studio/packages.nix {};
+  android-studio = androidStudioPackages.stable;
+  android-studio-preview = androidStudioPackages.preview;
 
   antfs-cli = callPackage ../applications/misc/antfs-cli {};
 
