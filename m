From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waterfox-unwrapped: init at 6.7.11
Date: Tue, 30 Dec 2025 13:52:16 +0000
Message-ID: <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318/commits/a15169c113e9cfc9122a44fa2bc0438f2b8087df
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 .../by-name/wa/waterfox-unwrapped/package.nix | 80 +++++++++++++++++++
 .../remove-implied-distribution-id.patch      | 10 +++
 .../remove-missing-icons.patch                | 18 +++++
 pkgs/by-name/wa/waterfox-unwrapped/update.sh  | 13 +++
 4 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/wa/waterfox-unwrapped/package.nix
 create mode 100644 pkgs/by-name/wa/waterfox-unwrapped/remove-implied-distribution-id.patch
 create mode 100644 pkgs/by-name/wa/waterfox-unwrapped/remove-missing-icons.patch
 create mode 100755 pkgs/by-name/wa/waterfox-unwrapped/update.sh

diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix
new file mode 100644
index 000000000000..bdae9fc9c55c
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-unwrapped/package.nix
@@ -0,0 +1,80 @@
+{
+  buildMozillaMach,
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+  stdenv,
+}:
+
+(buildMozillaMach rec {
+  pname = "waterfox";
+  version = "153.9.0";
+  packageVersion = "6.7.11";
+  applicationName = "Waterfox";
+  binaryName = "waterfox";
+  branding = "waterfox/browser/branding";
+  src = fetchFromGitHub {
+    owner = "BrowserWorks";
+    repo = "waterfox";
+    tag = packageVersion;
+    hash = "sha256-aldZt+cQ4PZSHvIBsM+rbh2/WMYCQxtW3crGnPgEWtY=";
+    leaveDotGit = true;
+    fetchSubmodules = true;
+    # We can't clone the submodules with SSH.
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/.git_head
+      rm -rf $out/.git
+    '';
+  };
+
+  extraPatches = [
+    # Some of the icons are missing and cause the build to crash. Removing them fixes the issue.
+    ./remove-missing-icons.patch
+
+    # conflicts with the distribution id set by buildMozillaMach
+    ./remove-implied-distribution-id.patch
+  ];
+
+  extraPostPatch = ''
+    # `buildMozillaMach` will take care of the build.
+    rm .mozconfig .mozconfig-*
+
+    # Override the default Firefox version.
+    for fn in browser/config/version.txt browser/config/version_display.txt; do
+      echo "${packageVersion}" > "$fn"
+    done
+
+    export MOZ_SOURCE_REPO=${lib.removeSuffix ".git" src.url}
+    export MOZ_SOURCE_CHANGESET=$(<$src/.git_head)
+  '';
+
+  meta = {
+    broken = stdenv.buildPlatform.is32bit;
+    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    changelog = "https://github.com/BrowserWorks/waterfox/releases/tag/${src.tag}";
+    description = "Privacy-focused Firefox Fork";
+    homepage = "https://www.waterfox.com";
+    license = lib.licenses.mpl20;
+    mainProgram = "waterfox";
+    maintainers = with lib.maintainers; [
+      defelo
+      ethancedwards8
+      hythera
+    ];
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    platforms = lib.platforms.unix;
+  };
+  tests = { inherit (nixosTests) waterfox; };
+  updateScript = ./update.sh;
+}).override
+  {
+    enableAddonSigning = false;
+    enableAddonSideload = true;
+    enableCrashReporter = false;
+  }
diff --git a/pkgs/by-name/wa/waterfox-unwrapped/remove-implied-distribution-id.patch b/pkgs/by-name/wa/waterfox-unwrapped/remove-implied-distribution-id.patch
new file mode 100644
index 000000000000..7182619c40e5
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-unwrapped/remove-implied-distribution-id.patch
@@ -0,0 +1,10 @@
+--- a/waterfox/moz.configure
++++ b/waterfox/moz.configure
+@@ -6,7 +6,6 @@
+
+ imply_option("MOZ_APP_UA_NAME", "Firefox")
+ imply_option("MOZ_APP_PROFILE", "Waterfox")
+-imply_option("--with-distribution-id", "net.waterfox")
+
+ option(
+     env="MOZ_APPUPDATE_URL",
diff --git a/pkgs/by-name/wa/waterfox-unwrapped/remove-missing-icons.patch b/pkgs/by-name/wa/waterfox-unwrapped/remove-missing-icons.patch
new file mode 100644
index 000000000000..1f09fef22312
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-unwrapped/remove-missing-icons.patch
@@ -0,0 +1,18 @@
+diff --git a/browser/installer/package-manifest.in b/browser/installer/package-manifest.in
+index 64d9993530c3..8f107b65c5be 100644
+--- a/browser/installer/package-manifest.in
++++ b/browser/installer/package-manifest.in
+@@ -222,13 +222,10 @@
+ @RESPATH@/chrome/toolkit.manifest
+ #ifdef MOZ_GTK
+ @RESPATH@/browser/chrome/icons/default/default16.png
+-@RESPATH@/browser/chrome/icons/default/default22.png
+-@RESPATH@/browser/chrome/icons/default/default24.png
+ @RESPATH@/browser/chrome/icons/default/default32.png
+ @RESPATH@/browser/chrome/icons/default/default48.png
+ @RESPATH@/browser/chrome/icons/default/default64.png
+ @RESPATH@/browser/chrome/icons/default/default128.png
+-@RESPATH@/browser/chrome/icons/default/default256.png
+ #endif
+ 
+ ; [DevTools Startup Files]
diff --git a/pkgs/by-name/wa/waterfox-unwrapped/update.sh b/pkgs/by-name/wa/waterfox-unwrapped/update.sh
new file mode 100755
index 000000000000..fc8b1d0a7733
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-unwrapped/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update gnused
+
+set -euo pipefail
+
+pkgdir="pkgs/by-name/wa/waterfox-unwrapped"
+
+nix-update waterfox-unwrapped --src-only --override-filename "$pkgdir/package.nix"
+
+src="$(nix-build --no-out-link -A waterfox-unwrapped.src)"
+
+firefoxVersion=$(<"$src/browser/config/version.txt")
+sed -i -E "s|\bversion = \".*\";|version = \"$firefoxVersion\";|" "$pkgdir/package.nix"
