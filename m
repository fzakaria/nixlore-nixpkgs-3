From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] timeshift: migrate to by-name
Date: Thu, 26 Nov 2026 14:20:42 +0000
Message-ID: <593653.patch.1a08ce87b3fa@nixpkgs.nixlore.dev>
In-Reply-To: <593653@nixpkgs.nixlore.dev>
References: <593653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593653/commits/1a08ce87b3fa6816e5feac1d0aa5a4cf6d4e724e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/backup/timeshift/default.nix | 36 -----------
 .../applications/backup/timeshift/wrapper.nix | 62 -------------------
 pkgs/by-name/ti/timeshift/package.nix         | 37 +++++++++++
 pkgs/by-name/ti/timeshift/wrapper.nix         | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ---
 5 files changed, 99 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/backup/timeshift/default.nix
 delete mode 100644 pkgs/applications/backup/timeshift/wrapper.nix
 create mode 100644 pkgs/by-name/ti/timeshift/package.nix
 create mode 100644 pkgs/by-name/ti/timeshift/wrapper.nix

diff --git a/pkgs/applications/backup/timeshift/default.nix b/pkgs/applications/backup/timeshift/default.nix
deleted file mode 100644
index c5123672fbf2..000000000000
--- a/pkgs/applications/backup/timeshift/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  callPackage,
-  btrfs-progs,
-  coreutils,
-  cron,
-  debianutils,
-  grubPackage,
-  mount,
-  psmisc,
-  rsync,
-  timeshift-unwrapped,
-  umount,
-}:
-let
-  timeshift-wrapper = callPackage ./wrapper.nix { };
-in
-(timeshift-wrapper timeshift-unwrapped [
-  btrfs-progs
-  coreutils
-  cron
-  debianutils
-  grubPackage
-  mount
-  psmisc
-  rsync
-  umount
-]).overrideAttrs
-  (oldAttrs: {
-    meta = oldAttrs.meta // {
-      description = oldAttrs.meta.description;
-      longDescription = oldAttrs.meta.longDescription + ''
-        This package comes with runtime dependencies of command utilities provided by rsync, coreutils, mount, umount, psmisc, cron and btrfs.
-        If you want to use the commands provided by the system, use timeshift-minimal instead.
-      '';
-    };
-  })
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
deleted file mode 100644
index 144463b78da6..000000000000
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  wrapGAppsHook3,
-  gdk-pixbuf,
-  librsvg,
-  lndir,
-  shared-mime-info,
-  xapp-symbolic-icons,
-}:
-
-timeshift-unwrapped: runtimeDeps:
-stdenvNoCC.mkDerivation {
-  inherit (timeshift-unwrapped) pname version outputs;
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    lndir
-  ];
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.concatMapStrings (outputName: ''
-    mkdir -p "''$${outputName}"
-    lndir -silent "${timeshift-unwrapped.${outputName}}" "''$${outputName}"
-  '') timeshift-unwrapped.outputs
-  + ''
-    runHook postInstall
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs=(
-      ${lib.optionalString (runtimeDeps != [ ]) "--prefix PATH : ${lib.makeBinPath runtimeDeps}"}
-    )
-    gappsWrapperArgs+=(
-      # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${
-        lib.makeSearchPath "share" [
-          gdk-pixbuf
-          librsvg
-          shared-mime-info
-          xapp-symbolic-icons
-        ]
-      }"
-      "''${makeWrapperArgs[@]}"
-    )
-    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
-    wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
-    # Substitute app_command to look for the `timeshift-gtk` in $out.
-    unlink "$out/bin/timeshift-launcher"
-    substitute ${lib.getExe' timeshift-unwrapped "timeshift-launcher"} "$out/bin/timeshift-launcher" \
-      --replace-fail "app_command=${lib.getExe' timeshift-unwrapped "timeshift-gtk"}" "app_command=$out/bin/timeshift-gtk"
-    chmod +x "$out/bin/timeshift-launcher"
-  '';
-
-  inherit (timeshift-unwrapped) meta;
-}
diff --git a/pkgs/by-name/ti/timeshift/package.nix b/pkgs/by-name/ti/timeshift/package.nix
new file mode 100644
index 000000000000..7ca5cf4e7a2d
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift/package.nix
@@ -0,0 +1,37 @@
+{
+  callPackage,
+  btrfs-progs,
+  coreutils,
+  cron,
+  debianutils,
+  grubPackage ? grub2,
+  grub2,
+  mount,
+  psmisc,
+  rsync,
+  timeshift-unwrapped,
+  umount,
+}:
+let
+  timeshift-wrapper = callPackage ./wrapper.nix { };
+in
+(timeshift-wrapper timeshift-unwrapped [
+  btrfs-progs
+  coreutils
+  cron
+  debianutils
+  grubPackage
+  mount
+  psmisc
+  rsync
+  umount
+]).overrideAttrs
+  (oldAttrs: {
+    meta = oldAttrs.meta // {
+      description = oldAttrs.meta.description;
+      longDescription = oldAttrs.meta.longDescription + ''
+        This package comes with runtime dependencies of command utilities provided by rsync, coreutils, mount, umount, psmisc, cron and btrfs.
+        If you want to use the commands provided by the system, use timeshift-minimal instead.
+      '';
+    };
+  })
diff --git a/pkgs/by-name/ti/timeshift/wrapper.nix b/pkgs/by-name/ti/timeshift/wrapper.nix
new file mode 100644
index 000000000000..144463b78da6
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift/wrapper.nix
@@ -0,0 +1,62 @@
+{
+  stdenvNoCC,
+  lib,
+  wrapGAppsHook3,
+  gdk-pixbuf,
+  librsvg,
+  lndir,
+  shared-mime-info,
+  xapp-symbolic-icons,
+}:
+
+timeshift-unwrapped: runtimeDeps:
+stdenvNoCC.mkDerivation {
+  inherit (timeshift-unwrapped) pname version outputs;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    lndir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.concatMapStrings (outputName: ''
+    mkdir -p "''$${outputName}"
+    lndir -silent "${timeshift-unwrapped.${outputName}}" "''$${outputName}"
+  '') timeshift-unwrapped.outputs
+  + ''
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs=(
+      ${lib.optionalString (runtimeDeps != [ ]) "--prefix PATH : ${lib.makeBinPath runtimeDeps}"}
+    )
+    gappsWrapperArgs+=(
+      # Thumbnailers
+      --prefix XDG_DATA_DIRS : "${
+        lib.makeSearchPath "share" [
+          gdk-pixbuf
+          librsvg
+          shared-mime-info
+          xapp-symbolic-icons
+        ]
+      }"
+      "''${makeWrapperArgs[@]}"
+    )
+    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
+    wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
+    unlink "$out/bin/timeshift-launcher"
+    substitute ${lib.getExe' timeshift-unwrapped "timeshift-launcher"} "$out/bin/timeshift-launcher" \
+      --replace-fail "app_command=${lib.getExe' timeshift-unwrapped "timeshift-gtk"}" "app_command=$out/bin/timeshift-gtk"
+    chmod +x "$out/bin/timeshift-launcher"
+  '';
+
+  inherit (timeshift-unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7bbe8708b89..dc5a9527916b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8400,13 +8400,6 @@ with pkgs;
     versionSuffix = "esr";
   };
 
-  inherit
-    ({
-      timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
-    })
-    timeshift
-    ;
-
   tlp = callPackage ../tools/misc/tlp { };
 
   trustedqsl = tqsl; # Alias added 2019-02-10
