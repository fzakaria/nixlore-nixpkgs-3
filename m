From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-signal: use goolm, drop libolm support
Date: Wed, 16 Dec 2026 18:14:05 +0000
Message-ID: <603319.patch.1b0c43061943@nixpkgs.nixlore.dev>
In-Reply-To: <603319@nixpkgs.nixlore.dev>
References: <603319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603319/commits/1b0c43061943f4a624c5790659c567bc6ec22fec
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md       |  2 ++
 pkgs/by-name/ma/mautrix-signal/package.nix | 35 ++++++----------------
 2 files changed, 11 insertions(+), 26 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..859c456e83f4 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -41,6 +41,8 @@
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
   - `nitro-tpm-attest` now exits with 75 instead of 1 on temporary failures, such as too little NV memory.
 
+- `mautrix-signal` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
+
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 9bf8586aeb25..6d477e26dc1f 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -3,16 +3,9 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  olm,
   libsignal-ffi,
   zlib,
   versionCheckHook,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
 }:
 
 let
@@ -30,21 +23,15 @@ buildGoModule (finalAttrs: {
     hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
   };
 
-  buildInputs =
-    (lib.optional (!withGoolm) olm)
-    ++ (lib.optional withGoolm stdenv.cc.cc.lib)
-    ++ [
-      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
-      # see https://github.com/mautrix/signal/issues/401
-      libsignal-ffi
-      zlib
-    ];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
+    # see https://github.com/mautrix/signal/issues/401
+    libsignal-ffi
+    zlib
+  ];
 
-  tags = lib.optional (!withGoolm) "libolm";
-
-  env = lib.optionalAttrs withGoolm {
-    CGO_LDFLAGS = toString [ cppStdLib ];
-  };
+  env.CGO_LDFLAGS = toString [ cppStdLib ];
 
   vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
 
@@ -57,11 +44,7 @@ buildGoModule (finalAttrs: {
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
-  ''
-  + (lib.optionalString (!withGoolm) ''
-    # When using libolm, the tests need explicit linking to libstdc++
-    export CGO_LDFLAGS="${cppStdLib}"
-  '');
+  '';
 
   postCheck = ''
     unset LD_LIBRARY_PATH
