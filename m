From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: rename to wiki-js_2
Date: Thu, 26 Nov 2026 14:41:32 +0000
Message-ID: <593664.patch.84da0656094a@nixpkgs.nixlore.dev>
In-Reply-To: <593664@nixpkgs.nixlore.dev>
References: <593664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593664/commits/84da0656094abddfc25e7ae64ff74dbb53c82105
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wiki-js.nix |  6 +--
 nixos/tests/wiki-js/v2.nix                  |  2 +-
 pkgs/by-name/wi/wiki-js/package.nix         | 49 -------------------
 pkgs/by-name/wi/wiki-js/update.sh           | 13 ------
 pkgs/by-name/wi/wiki-js_2/package.nix       | 52 +++++++++++++++++++++
 pkgs/by-name/wi/wiki-js_2/update.sh         | 13 ++++++
 pkgs/top-level/aliases.nix                  |  1 +
 7 files changed, 70 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wiki-js/package.nix
 delete mode 100755 pkgs/by-name/wi/wiki-js/update.sh
 create mode 100644 pkgs/by-name/wi/wiki-js_2/package.nix
 create mode 100755 pkgs/by-name/wi/wiki-js_2/update.sh

diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 3bb0a34c93f4..c99f74fabe7f 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -45,7 +45,7 @@ in
 
     package = mkPackageOption pkgs "wiki-js" { } // {
       relatedPackages = [
-        "wiki-js"
+        "wiki-js_2"
         "wiki-js_3"
       ];
       default =
@@ -53,7 +53,7 @@ in
           pkgs.wiki-js_3
         else
           throw ''
-            `services.wiki-js.package` must be set to `wiki-js_3` (use Wiki.js v3) or `wiki-js` (use Wiki.js v2) because upgrading to Wiki.js v3 requires manual intervention (see https://docs.js.wiki/setup/upgrade#migration-process)
+            `services.wiki-js.package` must be set to `wiki-js_3` (use Wiki.js v3) or `wiki-js_2` (use Wiki.js v2) because upgrading to Wiki.js v3 requires manual intervention (see https://docs.js.wiki/setup/upgrade#migration-process)
           '';
       defaultText = lib.literalMD "`wiki-js_3` (`system.stateVersion` >= 27.05); else unset";
       example = "wiki-js_3";
@@ -109,7 +109,7 @@ in
               description = ''
                 Database driver to use for persistence. Please note that `sqlite`
                 is currently not supported as the build process for it is currently not implemented
-                in `pkgs.wiki-js` and it's not recommended by upstream for
+                in Wiki.js and it's not recommended by upstream for
                 production use.
               '';
             };
diff --git a/nixos/tests/wiki-js/v2.nix b/nixos/tests/wiki-js/v2.nix
index fbc1f103ce01..3cc3373a7dc1 100644
--- a/nixos/tests/wiki-js/v2.nix
+++ b/nixos/tests/wiki-js/v2.nix
@@ -4,7 +4,7 @@
 
   imports = [ ./common.nix ];
 
-  nodes.machine.services.wiki-js.package = pkgs.wiki-js;
+  nodes.machine.services.wiki-js.package = pkgs.wiki-js_2;
 
   testScript =
     let
diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
deleted file mode 100644
index 0b04af51dd63..000000000000
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wiki-js";
-  version = "2.5.317";
-
-  src = fetchurl {
-    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
-  };
-
-  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
-  # Unpacking into the parent directory would also copy `env-vars` into `$out`
-  # in the `installPhase` which ultimately means that the package retains
-  # references to build tools and the tarball.
-  preUnpack = ''
-    mkdir source
-    cd source
-  '';
-
-  sourceRoot = ".";
-
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r . $out
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests.wiki-js) v2; };
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://js.wiki/";
-    description = "Modern and powerful wiki app built on Node.js";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ minosimo ];
-  };
-})
diff --git a/pkgs/by-name/wi/wiki-js/update.sh b/pkgs/by-name/wi/wiki-js/update.sh
deleted file mode 100755
index 63015800e691..000000000000
--- a/pkgs/by-name/wi/wiki-js/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
-
-targetVersion="${1:-$latestTag}"
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version wiki-js "${targetVersion}"
-  nix-build -A wiki-js
-else
-  echo "wiki-js is already up-to-date"
-fi
diff --git a/pkgs/by-name/wi/wiki-js_2/package.nix b/pkgs/by-name/wi/wiki-js_2/package.nix
new file mode 100644
index 000000000000..2312d22a43ce
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-js_2/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wiki-js_2";
+  version = "2.5.317";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
+    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
+  };
+
+  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
+  # Unpacking into the parent directory would also copy `env-vars` into `$out`
+  # in the `installPhase` which ultimately means that the package retains
+  # references to build tools and the tarball.
+  preUnpack = ''
+    mkdir source
+    cd source
+  '';
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests.wiki-js) v2; };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    homepage = "https://docs.requarks.io/";
+    description = "Modern and powerful wiki app built on Node.js";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ minosimo ];
+  };
+})
diff --git a/pkgs/by-name/wi/wiki-js_2/update.sh b/pkgs/by-name/wi/wiki-js_2/update.sh
new file mode 100755
index 000000000000..7c4b95c90b51
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-js_2/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js_2" | tr -d '"')"
+latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki-v2.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
+
+targetVersion="${1:-$latestTag}"
+if [ ! "${oldVersion}" = "${targetVersion}" ]; then
+  update-source-version wiki-js_2 "${targetVersion}"
+  nix-build -A wiki-js_2
+else
+  echo "wiki-js is already up-to-date"
+fi
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5027d4fb4935..5f5344098ed8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3044,6 +3044,7 @@ mapAliases {
   whisky = throw "'whisky' has been removed as it was archived upstream and its Wine download is no longer available"; # Added 2026-11-30
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
+  wiki-js = throw "`wiki-js` has been renamed to `wiki-js_2`"; # Added 2026-11-26
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
   windsurf = warnAlias "'windsurf' has been rebranded and replaced as 'devin-desktop'" devin-desktop;
