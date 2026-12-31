From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defold: pin release commit, fix defold-bob, add missing dependencies
Date: Thu, 31 Dec 2026 00:18:13 +0000
Message-ID: <609631.patch.b8049e9a99a0@nixpkgs.nixlore.dev>
In-Reply-To: <609631@nixpkgs.nixlore.dev>
References: <609631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609631/commits/b8049e9a99a05f3896018fafc6f1993a01e19bb8
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 44 ++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index e32e058cfaa4..8a8dc235fb23 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -15,6 +15,7 @@
   lib,
   libGL,
   libGLU,
+  libdrm,
   libgbm,
   libx11,
   libxcursor,
@@ -30,9 +31,12 @@
   openjdk25,
   pango,
   stdenv,
+  tzdata,
   versionCheckHook,
   vulkan-loader,
   writeScript,
+  xdg-utils,
+  zip,
   zlib,
   uiScale ? "1.0",
 }:
@@ -40,11 +44,15 @@ let
   pname = "defold";
   version = "1.14.2";
 
+  # Upstream has the habit of moving tags after publishing, so we pin the commit instead.
+  # The release commit is the sha1 in https://d.defold.com/stable/info.json
+  rev = "6e41e89fcfe6b560631b4387edbe3740c398f73c";
+
   defold = stdenv.mkDerivation {
     inherit pname version;
 
     src = fetchurl {
-      url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.tar.gz";
+      url = "https://d.defold.com/archive/stable/${rev}/stable/editor2/Defold-x86_64-linux.tar.gz";
       hash = "sha256-PonhK3iN5A7WDMagAhGZYdAaBNoQ7EBXIPsNAMduFvM=";
     };
 
@@ -118,7 +126,8 @@ let
   };
 in
 buildFHSEnv {
-  name = pname;
+  inherit pname version;
+  executableName = ".defold-fhsenv";
 
   targetPkgs = pkgs: [
     cairo
@@ -132,6 +141,7 @@ buildFHSEnv {
     gtk3
     libGL
     libGLU
+    libdrm
     libgbm
     libx11
     libxcursor
@@ -143,25 +153,47 @@ buildFHSEnv {
     libxxf86vm
     openal
     pango
+    tzdata
     vulkan-loader
+    xdg-utils
+    zip
     zlib
   ];
 
-  runScript = "Defold";
+  nativeBuildInputs = [ makeWrapper ];
+
+  profile = ''
+    export LANG="''${LANG:-C.UTF-8}"
+  '';
+
+  runScript = "";
 
   extraInstallCommands = ''
+    makeWrapper $out/bin/.defold-fhsenv $out/bin/defold --add-flags /usr/bin/Defold
+    makeWrapper $out/bin/.defold-fhsenv $out/bin/defold-bob --add-flags /usr/bin/defold-bob
+
     mkdir -p $out/share/applications $out/share/icons/hicolor/512x512/apps
-    ln -s ${defold}/bin/defold-bob $out/bin/defold-bob
     ln -s ${defold}/share/applications/*.desktop $out/share/applications/
     ln -s ${defold}/share/icons/hicolor/512x512/apps/defold.png $out/share/icons/hicolor/512x512/apps/defold.png
   '';
 
   passthru = {
+    unwrapped = defold;
+
     updateScript = writeScript "update-defold" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p curl jq nix-update
-      version=$(curl -s https://d.defold.com/editor-alpha/info.json | jq -r .version)
-      nix-update defold --version "$version"
+      set -euo pipefail
+
+      info=$(curl -fsS https://d.defold.com/stable/info.json)
+      version=$(echo "$info" | jq -r .version)
+      rev=$(echo "$info" | jq -r .sha1)
+
+      sed -i "s/^  version = \".*\";/  version = \"$version\";/" pkgs/by-name/de/defold/package.nix
+      sed -i "s/^  rev = \".*\";/  rev = \"$rev\";/" pkgs/by-name/de/defold/package.nix
+
+      # nix-update only refreshes the hash of an unchanged version with --version skip
+      nix-update defold.unwrapped --version skip
     '';
   };
 
