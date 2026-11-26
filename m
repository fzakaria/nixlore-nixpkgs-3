From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] timeshift-minimal: migrate to by-name
Date: Thu, 26 Nov 2026 14:20:40 +0000
Message-ID: <593653.patch.52894bbfb59c@nixpkgs.nixlore.dev>
In-Reply-To: <593653@nixpkgs.nixlore.dev>
References: <593653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593653/commits/52894bbfb59c2b777787d1dd2b895e1a03385873
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/backup/timeshift/minimal.nix | 16 -----
 pkgs/by-name/ti/timeshift-minimal/package.nix | 16 +++++
 pkgs/by-name/ti/timeshift-minimal/wrapper.nix | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 78 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/backup/timeshift/minimal.nix
 create mode 100644 pkgs/by-name/ti/timeshift-minimal/package.nix
 create mode 100644 pkgs/by-name/ti/timeshift-minimal/wrapper.nix

diff --git a/pkgs/applications/backup/timeshift/minimal.nix b/pkgs/applications/backup/timeshift/minimal.nix
deleted file mode 100644
index e30c143419b0..000000000000
--- a/pkgs/applications/backup/timeshift/minimal.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  callPackage,
-  timeshift-unwrapped,
-}:
-let
-  timeshift-wrapper = callPackage ./wrapper.nix { };
-in
-(timeshift-wrapper timeshift-unwrapped [ ]).overrideAttrs (oldAttrs: {
-  meta = oldAttrs.meta // {
-    description = oldAttrs.meta.description + " (without runtime dependencies)";
-    longDescription = oldAttrs.meta.longDescription + ''
-      This package is a wrapped version of timeshift-unwrapped
-      without runtime dependencies of command utilities.
-    '';
-  };
-})
diff --git a/pkgs/by-name/ti/timeshift-minimal/package.nix b/pkgs/by-name/ti/timeshift-minimal/package.nix
new file mode 100644
index 000000000000..e30c143419b0
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift-minimal/package.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  timeshift-unwrapped,
+}:
+let
+  timeshift-wrapper = callPackage ./wrapper.nix { };
+in
+(timeshift-wrapper timeshift-unwrapped [ ]).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    description = oldAttrs.meta.description + " (without runtime dependencies)";
+    longDescription = oldAttrs.meta.longDescription + ''
+      This package is a wrapped version of timeshift-unwrapped
+      without runtime dependencies of command utilities.
+    '';
+  };
+})
diff --git a/pkgs/by-name/ti/timeshift-minimal/wrapper.nix b/pkgs/by-name/ti/timeshift-minimal/wrapper.nix
new file mode 100644
index 000000000000..144463b78da6
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift-minimal/wrapper.nix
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
index 2513ea78bce9..26d84d9504fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8404,11 +8404,9 @@ with pkgs;
     ({
       timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { };
       timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
-      timeshift-minimal = callPackage ../applications/backup/timeshift/minimal.nix { };
     })
     timeshift-unwrapped
     timeshift
-    timeshift-minimal
     ;
 
   tlp = callPackage ../tools/misc/tlp { };
