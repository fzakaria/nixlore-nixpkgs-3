From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libiconvReal: add UTF-8-MAC encoding patch
Date: Mon, 28 Dec 2026 15:13:29 +0000
Message-ID: <608530.patch.85069683b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <608530@nixpkgs.nixlore.dev>
References: <608530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608530/commits/85069683b7f71384d097ddcc116cddaa3dabc0a3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libiconv/default.nix            | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 2e24e6a509e0..5f1762edc762 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -2,6 +2,7 @@
   fetchurl,
   stdenv,
   lib,
+  gperf,
   updateAutotoolsGnuConfigScriptsHook,
   enableStatic ? stdenv.hostPlatform.isStatic,
   enableShared ? !stdenv.hostPlatform.isStatic,
@@ -19,11 +20,28 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-iN2WqMBGTsoUT8eRrmDNMc2O54Mh5nOX4l/AlcShmqY=";
   };
 
+  patches =
+    # Add support for the UTF-8-MAC encoding. This is needed for correct behavior of applications that interact with
+    # the filesystem on Darwin because it uses a variant of NFD to store filenames.
+    lib.optionals enableDarwinABICompat [
+      (fetchurl {
+        url = "https://raw.githubusercontent.com/macports/macports-ports/ce1083dbec406fcea0f2678308ae85639798aa6e/textproc/libiconv/files/patch-utf8mac.diff";
+        hash = "sha256-aqoTDIunKnWLHPizdWbU6eCDZXaj2s+GJwtg6Spzfio=";
+      })
+    ];
+
+  # The patch for UTF-8-MAC requires -p0. It can’t use `fetchpatch2` because that results in an infinite recursion.
+  patchFlags = [ "-p0" ];
+
   enableParallelBuilding = true;
 
   # necessary to build on FreeBSD native pending inclusion of
   # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+  ]
+  # Darwin’s UTF-8-MAC patch requires `aliases.h` to be regenerated, which requires gperf.
+  ++ lib.optionals enableDarwinABICompat [ gperf ];
 
   strictDeps = true;
 
@@ -84,6 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
   # remove after gnulib is updated
   ++ lib.optional stdenv.hostPlatform.isCygwin "gl_cv_clean_version_stddef=yes";
 
+  preBuild =
+    # The UTF-8-MAC patch requires regenerating `flags.h` and `aliases.h`
+    lib.optionalString enableDarwinABICompat ''
+      rm lib/{aliases,flags,canonical,canonical_local}.h
+      make -f Makefile.devel lib/{aliases,flags,canonical,canonical_local}.h
+    '';
+
   passthru = { inherit (finalAttrs) setupHooks; };
 
   __structuredAttrs = true;
