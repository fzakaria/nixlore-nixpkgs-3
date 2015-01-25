From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default applications for xserver specified by mime types
Date: Sun, 25 Jan 2015 22:32:56 +0000
Message-ID: <5966.patch.a18df93b7c5d@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966/commits/a18df93b7c5d7625a5c44f4d475575f08e04ae8e
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix        | 27 ++++++-
 .../make-desktopitem/default.nix              |  2 +
 pkgs/misc/defaultapps.nix                     | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 102 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/misc/defaultapps.nix

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 64e0d4d8050e..54e848c62511 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -381,6 +381,27 @@ in
           if possible.
         '';
       };
+
+      defaultApps = mkOption {
+        default = [];
+        example = literalExample ''[
+          {mimetypes = ["text/plain" "text/css"]; exec = "/run/current-system/sw/bin/sublime";}
+          {mimetypes = ["image/png" "image/jpeg" "image/gif"]; exec = "/run/current-system/sw/bin/gpicview";}
+          {
+            mimetypes = ["video/x-msvideo" "video/mp4" "application/mp4" "video/x-m4v" "video/x-ms-wmv"
+              "video/x-matroska" "video/quicktime"];
+            exec = "/run/current-system/sw/bin/mpv --hwdec=vdpau --vo=vdpau --no-terminal --force-window";
+          }
+        ]'';
+        description = ''
+          Default application list by mimetypes. This is used by file managers
+          and web browsers. To apply this option in some cases you need to
+          re-login beside to rebuild the configuration. Keep in mind that there
+          are many mimetypes per file, to get right mimetype use commands like
+          `file --mime-type ./file.ext` and file preferences of your file manager.
+        '';
+      };
+
     };
 
   };
@@ -443,7 +464,10 @@ in
         pkgs.xterm
         pkgs.xdg_utils
       ]
-      ++ optional (elem "virtualbox" cfg.videoDrivers) xorg.xrefresh;
+      ++ optional (elem "virtualbox" cfg.videoDrivers) xorg.xrefresh
+      ++ optionals (cfg.defaultApps != []) [(pkgs.makeDefaultApps {
+        applist = cfg.defaultApps;
+      }) pkgs.perlPackages.FileMimeInfo ];
 
     environment.pathsToLink =
       [ "/etc/xdg" "/share/xdg" "/share/applications" "/share/icons" "/share/pixmaps" ];
@@ -593,4 +617,3 @@ in
   };
 
 }
-
diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index c7f2aea23393..c6f4ed9c9e5c 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -10,6 +10,7 @@
 , mimeType ? ""
 , categories ? "Application;Other;"
 , encoding ? "UTF-8"
+, noDisplay ? "false"
 }:
 
 stdenv.mkDerivation {
@@ -28,6 +29,7 @@ stdenv.mkDerivation {
     MimeType=${mimeType}
     Categories=${categories}
     Encoding=${encoding}
+    NoDisplay=${noDisplay}
     EOF
   '';
 }
diff --git a/pkgs/misc/defaultapps.nix b/pkgs/misc/defaultapps.nix
new file mode 100644
index 000000000000..38f9053a6d3a
--- /dev/null
+++ b/pkgs/misc/defaultapps.nix
@@ -0,0 +1,71 @@
+{ pkgs, lib }:
+{ applist }:
+let
+  # Example:
+  # applist = [
+  #   {mimetypes = ["text/plain" "text/css"]; exec = "${pkgs.sublime3}/bin/sublime";}
+  #   {mimetypes = ["text/html"]; exec = "${pkgs.firefox}/bin/firefox";}
+  # ];
+
+  zeroArgv = cmd: builtins.head (lib.splitString " " cmd);
+  lastInPath = path: lib.last (lib.splitString "/" path);
+
+  mimetypeList = lib.flatten (map (item: (map (m: rec {
+    mimetype = m;
+    exec = item.exec;
+    name = (zeroArgv (lastInPath exec));
+    hash = builtins.hashString "md5" (exec+mimetypes);
+    desktop = "${name}-${hash}.desktop";
+    mimetypes = lib.concatStringsSep ";" item.mimetypes;
+    outPath = desktopItem name exec hash mimetypes;
+  }) item.mimetypes)) applist);
+
+  desktopItem = name: exec: hash: mimetypes:
+    pkgs.makeDesktopItem {
+      name = builtins.unsafeDiscardStringContext "${name}-${hash}";
+      inherit exec;
+      mimeType = mimetypes;
+      desktopName = "${name}";
+      genericName = "NixOS default";
+      noDisplay = "true";
+    };
+
+  defaultsListString = lib.concatStringsSep "\n" (
+    map (item: item.mimetype+"="+item.desktop+";") mimetypeList
+  );
+
+  mimeappsListFile = pkgs.writeTextFile {
+    name = "mimeapps.list";
+    destination = "/share/applications/mimeapps.list";
+    text = ''
+      [Default Applications]
+      ${defaultsListString}
+
+      [Added Associations]
+      ${defaultsListString}
+    '';
+  };
+
+  defaultsListFile = pkgs.writeTextFile {
+    name = "defaults.list";
+    destination = "/share/applications/defaults.list";
+    text = ''
+      [Default Applications]
+      ${defaultsListString}
+    '';
+  };
+
+  mimeinfoCacheFile = pkgs.writeTextFile {
+    name = "mimeinfo.cache";
+    destination = "/share/applications/mimeinfo.cache";
+    text = ''
+      [MIME Cache]
+      ${defaultsListString}
+    '';
+  };
+
+in pkgs.buildEnv {
+  name = "defaultapps";
+  paths = mimetypeList ++ [ mimeappsListFile defaultsListFile mimeinfoCacheFile ];
+  pathsToLink = [ "/share/applications" ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a66fdcef1aa..b970f304cb43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -380,6 +380,10 @@ let
 
   libredirect = callPackage ../build-support/libredirect { };
 
+  makeDefaultApps = import ../misc/defaultapps.nix {
+    inherit pkgs lib;
+  };
+
   makeDesktopItem = import ../build-support/make-desktopitem {
     inherit stdenv;
   };
