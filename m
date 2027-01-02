From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bat-extras: 2024.08.24-unstable-2025-02-22 -> 2027.01.02
Date: Sat, 02 Jan 2027 14:15:41 +0000
Message-ID: <610637.patch.9712f61a1fdc@nixpkgs.nixlore.dev>
In-Reply-To: <610637@nixpkgs.nixlore.dev>
References: <610637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610637/commits/9712f61a1fdc8dac9f2d86ecb4313aaa4db6078b
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/bat-extras/buildBatExtrasPkg.nix |  9 ++++-----
 pkgs/tools/misc/bat-extras/modules/batgrep.nix  |  3 ---
 pkgs/tools/misc/bat-extras/modules/batman.nix   |  7 +++++++
 pkgs/tools/misc/bat-extras/modules/batpipe.nix  | 17 +++++++++++++----
 pkgs/tools/misc/bat-extras/modules/core.nix     |  8 ++++----
 .../patches/batpipe-skip-outdated-test.patch    | 12 ------------
 6 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/misc/bat-extras/patches/batpipe-skip-outdated-test.patch

diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
index fd2bbbca5f9a..a4c27d0531a8 100644
--- a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
+++ b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
@@ -69,12 +69,11 @@ lib.extendMkDerivation {
         runHook preInstall
         mkdir -p $out/bin
         cp -p bin/${name} $out/bin/${name}
-      ''
-      + lib.optionalString (dependencies != [ ]) ''
+
         wrapProgram $out/bin/${name} \
-          --prefix PATH : ${lib.makeBinPath dependencies}
-      ''
-      + ''
+          ${lib.optionalString (dependencies != [ ]) "--prefix PATH : ${lib.makeBinPath dependencies}"} \
+          --suffix PATH : ${lib.makeBinPath [ bat ]}
+
         runHook postInstall
       '';
 
diff --git a/pkgs/tools/misc/bat-extras/modules/batgrep.nix b/pkgs/tools/misc/bat-extras/modules/batgrep.nix
index 72fc2ee8c076..8ce898761c5b 100644
--- a/pkgs/tools/misc/bat-extras/modules/batgrep.nix
+++ b/pkgs/tools/misc/bat-extras/modules/batgrep.nix
@@ -11,8 +11,5 @@ buildBatExtrasPkg {
     coreutils
     ripgrep
   ];
-  # The tests are broken with the new bat 0.26.0
-  # https://github.com/eth-p/bat-extras/issues/143
-  doCheck = false;
   meta.description = "Quickly search through and highlight files using ripgrep";
 }
diff --git a/pkgs/tools/misc/bat-extras/modules/batman.nix b/pkgs/tools/misc/bat-extras/modules/batman.nix
index bf518657c6a9..a22491c4c97e 100644
--- a/pkgs/tools/misc/bat-extras/modules/batman.nix
+++ b/pkgs/tools/misc/bat-extras/modules/batman.nix
@@ -10,5 +10,12 @@ buildBatExtrasPkg {
   shellInit = {
     flags = [ "--export-env" ];
   };
+
+  # Otherwise MANPAGER points to .batman-wrapped, which skips the wrapper's PATH
+  postInstall = ''
+    substituteInPlace $out/bin/.batman-wrapped \
+      --replace-fail 'SELF_NC="''${BASH_SOURCE:-$0}"' "SELF_NC=\"$out/bin/batman\""
+  '';
+
   meta.description = "Read system manual pages (man) using bat as the manual page formatter";
 }
diff --git a/pkgs/tools/misc/bat-extras/modules/batpipe.nix b/pkgs/tools/misc/bat-extras/modules/batpipe.nix
index c9cfdc7253a9..9362edcb174c 100644
--- a/pkgs/tools/misc/bat-extras/modules/batpipe.nix
+++ b/pkgs/tools/misc/bat-extras/modules/batpipe.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bash,
   buildBatExtrasPkg,
   less,
   procps,
@@ -15,12 +16,20 @@ buildBatExtrasPkg {
     flags = [ ];
   };
 
-  patches = [
-    ../patches/batpipe-skip-outdated-test.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
     ../patches/batpipe-skip-detection-tests.patch
   ];
 
+  postPatch = ''
+    substituteInPlace test/suite/batpipe.sh \
+      --replace-fail "#!/usr/bin/env bash" "#!${lib.getExe bash}"
+  '';
+
+  # Otherwise LESSOPEN points to .batpipe-wrapped, which skips the wrapper's PATH
+  postInstall = ''
+    substituteInPlace $out/bin/.batpipe-wrapped \
+      --replace-fail 'SELF_NC="''${BASH_SOURCE:-$0}"' "SELF_NC=\"$out/bin/batpipe\""
+  '';
+
   meta.description = "Less (and soon bat) preprocessor for viewing more types of files in the terminal";
 }
diff --git a/pkgs/tools/misc/bat-extras/modules/core.nix b/pkgs/tools/misc/bat-extras/modules/core.nix
index 3d11b8c4a38f..c716dd020d29 100644
--- a/pkgs/tools/misc/bat-extras/modules/core.nix
+++ b/pkgs/tools/misc/bat-extras/modules/core.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation {
   pname = "bat-extras";
-  version = "2024.08.24-unstable-2025-02-22";
+  version = "2027.01.02";
 
   src = fetchFromGitHub {
     owner = "eth-p";
     repo = "bat-extras";
-    rev = "3860f0f1481f1d0e117392030f55ef19cc018ee4";
-    hash = "sha256-9TEq/LzE1Pty1Z3WFWR/TaNNKPp2LGBr0jzGBkOEGQo=";
+    tag = "v2027.01.02";
+    hash = "sha256-/FgaJWZl3I0ZiVCraTbaFHxUAU8/mKX6p3hZU/lkJtE=";
     fetchSubmodules = true;
   };
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
   # The per-script derivations will go ahead and patch the files they actually install.
   dontPatchShebangs = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Bash scripts that integrate bat with various command line tools";
diff --git a/pkgs/tools/misc/bat-extras/patches/batpipe-skip-outdated-test.patch b/pkgs/tools/misc/bat-extras/patches/batpipe-skip-outdated-test.patch
deleted file mode 100644
index 6ca368863d6c..000000000000
--- a/pkgs/tools/misc/bat-extras/patches/batpipe-skip-outdated-test.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/test/suite/batpipe.sh b/test/suite/batpipe.sh
-index e834f6e..2d9354d 100644
---- a/test/suite/batpipe.sh
-+++ b/test/suite/batpipe.sh
-@@ -51,6 +51,7 @@ test:viewer_gzip() {
- 
- test:batpipe_term_width() {
- 	description "Test support for BATPIPE_TERM_WIDTH"
-+	skip "Fails on a newer version of bat"
- 	snapshot STDOUT
- 
- 	export BATPIPE=color
