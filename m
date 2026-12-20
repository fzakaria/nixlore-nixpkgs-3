From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add unversioned library symlinks on OpenBSD
Date: Sun, 20 Dec 2026 05:43:10 +0000
Message-ID: <604946.patch.7d4343caed7f@nixpkgs.nixlore.dev>
In-Reply-To: <604946@nixpkgs.nixlore.dev>
References: <604946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604946/commits/7d4343caed7faac767881955d394d371a0d96e87
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../setup-hooks/openbsd-library-links.sh       | 17 +++++++++++++++++
 .../pkgs/openbsdSetupHook/setup-hook.sh        | 13 -------------
 pkgs/stdenv/generic/default.nix                |  7 ++++++-
 pkgs/test/stdenv/hooks.nix                     | 18 ++++++++++++++++++
 4 files changed, 41 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/openbsd-library-links.sh

diff --git a/pkgs/build-support/setup-hooks/openbsd-library-links.sh b/pkgs/build-support/setup-hooks/openbsd-library-links.sh
new file mode 100644
index 000000000000..d59f673db80d
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/openbsd-library-links.sh
@@ -0,0 +1,17 @@
+# shellcheck shell=bash
+
+# OpenBSD's linker finds libfoo.so.major.minor directly. Upstream LLD needs libfoo.so.
+fixupOutputHooks+=(makeOpenBSDUnversionedLinks)
+
+makeOpenBSDUnversionedLinks() {
+    local dir="${prefix:?}/lib" library link
+    [[ -d "$dir" && ! -L "$dir" ]] || return 0
+
+    # Prefer the newest version and keep existing linker names.
+    while IFS= read -r -d "" library; do
+        [[ -f "$library" && "$library" =~ ^(.+\.so)\.[0-9]+\.[0-9]+$ ]] || continue
+        link=${BASH_REMATCH[1]}
+        [[ ! -e "$link" && ! -L "$link" ]] || continue
+        ln -s "${library##*/}" "$link"
+    done < <(printf '%s\0' "$dir"/lib*.so.* | sort -zVr)
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
index dbd016fcb59c..e78d108ecbe3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
@@ -22,18 +22,5 @@ setBinownBingrp() {
   export BINGRP=$(id -g)
 }
 
-makeOpenBSDUnversionedLinks() {
-  [[ -d "$out/lib" ]] || return 0
-  pushd "$out/lib"
-  local l
-  for l in lib*.so.*; do
-    l="${l//.so.*/}"
-    [[ ! -f "$l.so" ]] || continue
-    ln -s "$l".so.* "$l.so"
-  done
-  popd
-}
-
 preConfigureHooks+=(addOpenBSDMakeFlags)
 postPatchHooks+=(fixOpenBSDInstallDirs setBinownBingrp)
-preFixupHooks+=(makeOpenBSDUnversionedLinks)
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6d78cc0f0c14..c6774526e4cc 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -105,7 +105,12 @@ let
 
     let
       defaultNativeBuildInputs =
-        extraNativeBuildInputs ++ defaultNativeBuildInputs0 ++ lib.optionals hasCC [ cc ];
+        extraNativeBuildInputs
+        ++ defaultNativeBuildInputs0
+        ++ lib.optionals (hostPlatform.isOpenBSD && hostPlatform.hasSharedLibraries) [
+          ../../build-support/setup-hooks/openbsd-library-links.sh
+        ]
+        ++ lib.optionals hasCC [ cc ];
 
       defaultBuildInputs = extraBuildInputs;
 
diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 38e17095f8fa..37cc0389e31b 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -174,4 +174,22 @@
     '';
   };
   # TODO: add strip
+
+  # Platform-specific hooks
+  openbsd-library-links = stdenv.mkDerivation {
+    name = "test-openbsd-library-links";
+    nativeBuildInputs = [ ../../build-support/setup-hooks/openbsd-library-links.sh ];
+    buildCommand = ''
+      mkdir -p "$out/lib"
+      cd "$out/lib"
+      touch libfoo.so.{1.20,2.9,2.10} libbar.so.{1.0,2.0} libbaz.so.1.2.3
+      ln -s libbar.so.1.0 libbar.so
+
+      prefix="$out" runHook fixupOutput
+
+      [[ $(readlink libfoo.so) == libfoo.so.2.10 ]]
+      [[ $(readlink libbar.so) == libbar.so.1.0 ]]
+      [[ ! -e libbaz.so ]]
+    '';
+  };
 }
