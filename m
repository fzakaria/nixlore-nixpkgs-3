From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] timeshift-unwrapped: migrate to by-name
Date: Thu, 26 Nov 2026 14:20:41 +0000
Message-ID: <593653.patch.21fab29c6a4f@nixpkgs.nixlore.dev>
In-Reply-To: <593653@nixpkgs.nixlore.dev>
References: <593653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593653/commits/21fab29c6a4febd97a309ca0d59ec829b30a01e1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backup/timeshift/unwrapped.nix            | 83 -------------------
 .../ti/timeshift-unwrapped/package.nix        | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 83 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/backup/timeshift/unwrapped.nix
 create mode 100644 pkgs/by-name/ti/timeshift-unwrapped/package.nix

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
deleted file mode 100644
index 4df6f969efa7..000000000000
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gettext,
-  help2man,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gtk3,
-  json-glib,
-  libgee,
-  util-linuxMinimal,
-  vte,
-  xapp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "timeshift";
-  version = "26.11.3";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "timeshift";
-    tag = finalAttrs.version;
-    hash = "sha256-Zk1RxrIyaUnlRs4vakvujlM3dZR8hGgDGOgwhC4HC98=";
-  };
-
-  postPatch = ''
-    for FILE in src/Core/Main.vala src/Utility/Device.vala; do
-      substituteInPlace "$FILE" \
-        --replace-fail "/sbin/blkid" "${lib.getExe' util-linuxMinimal "blkid"}"
-    done
-
-    substituteInPlace ./src/Utility/IconManager.vala \
-      --replace-fail "/usr/share" "$out/share"
-
-    # Substitute app_command to look for the `timeshift-gtk` in $out.
-    substituteInPlace ./src/timeshift-launcher \
-      --replace-fail "app_command='timeshift-gtk'" "app_command=$out/bin/timeshift-gtk"
-  '';
-
-  nativeBuildInputs = [
-    gettext
-    help2man
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    gtk3
-    json-glib
-    libgee
-    vte
-    xapp
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
-  meta = {
-    description = "System restore tool for Linux";
-    longDescription = ''
-      TimeShift creates filesystem snapshots using rsync+hardlinks or BTRFS snapshots.
-      Snapshots can be restored using TimeShift installed on the system or from Live CD or USB.
-    '';
-    homepage = "https://github.com/linuxmint/timeshift";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      ShamrockLee
-      bobby285271
-    ];
-  };
-})
diff --git a/pkgs/by-name/ti/timeshift-unwrapped/package.nix b/pkgs/by-name/ti/timeshift-unwrapped/package.nix
new file mode 100644
index 000000000000..4df6f969efa7
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift-unwrapped/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  help2man,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk3,
+  json-glib,
+  libgee,
+  util-linuxMinimal,
+  vte,
+  xapp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "timeshift";
+  version = "26.11.3";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "timeshift";
+    tag = finalAttrs.version;
+    hash = "sha256-Zk1RxrIyaUnlRs4vakvujlM3dZR8hGgDGOgwhC4HC98=";
+  };
+
+  postPatch = ''
+    for FILE in src/Core/Main.vala src/Utility/Device.vala; do
+      substituteInPlace "$FILE" \
+        --replace-fail "/sbin/blkid" "${lib.getExe' util-linuxMinimal "blkid"}"
+    done
+
+    substituteInPlace ./src/Utility/IconManager.vala \
+      --replace-fail "/usr/share" "$out/share"
+
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
+    substituteInPlace ./src/timeshift-launcher \
+      --replace-fail "app_command='timeshift-gtk'" "app_command=$out/bin/timeshift-gtk"
+  '';
+
+  nativeBuildInputs = [
+    gettext
+    help2man
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gtk3
+    json-glib
+    libgee
+    vte
+    xapp
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  meta = {
+    description = "System restore tool for Linux";
+    longDescription = ''
+      TimeShift creates filesystem snapshots using rsync+hardlinks or BTRFS snapshots.
+      Snapshots can be restored using TimeShift installed on the system or from Live CD or USB.
+    '';
+    homepage = "https://github.com/linuxmint/timeshift";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+      bobby285271
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26d84d9504fa..d7bbe8708b89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8402,10 +8402,8 @@ with pkgs;
 
   inherit
     ({
-      timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { };
       timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
     })
-    timeshift-unwrapped
     timeshift
     ;
 
