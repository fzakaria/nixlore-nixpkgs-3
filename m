From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_091/100]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Thu, 31 Dec 2026 11:25:49 +0000
Message-ID: <609787.patch.248e3fc3eeef@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/248e3fc3eeef09112ea96344fb72c640e6182caa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112549.swS2e0X2w8713mqgzEeDx7K1UWMOBDtx6GXEf3IrQDg@z>

Most distros not named Debian have been shipping this for a while now,
it's time we followed suit. See comment on why this needs an entire new
flavor of cflags.
---
 pkgs/build-support/cc-wrapper/add-flags.sh |  4 ++++
 pkgs/build-support/cc-wrapper/default.nix  | 13 +++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 4b9f71af4eab..ef0dd51cd77b 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -51,6 +51,10 @@ if [ -e @out@/nix-support/cc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
+if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags-before ]; then
+    NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@="$(< @out@/nix-support/libc-cflags-before) $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@"
+fi
+
 if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 96671a6ea383..ab2e358b57f8 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -783,6 +783,19 @@ stdenvNoCC.mkDerivation {
       + optionalString includeFortifyHeaders' ''
         include "${fortifyIncludeFlag}" "${fortify-headers}/include" >> $out/nix-support/libc-cflags
       ''
+      # Use 64-bit time_t and off_t (and friends) on 32-bit platforms.
+      # This allows 32-bit applications to deal with large files, and dates past 2038.
+      #
+      # NB: this is a glibc-ism, other libc implementations may have their own knobs,
+      # or have none at all (e.g. musl just always uses 64-bit).
+      #
+      # NB2: these are added _before_ the command-line flags passed to $CC, because
+      # $CC -U_FILE_OFFSET_BITS -D_FILE_OFFSET_BITS=32 is an idiom (ugh) used in
+      # multiple projects to conditionally use the old APIs in cases where that's
+      # relevant (e.g. for LD_PRELOADed wrappers).
+      + optionalString (targetPlatform.libc == "glibc" && targetPlatform.is32bit) ''
+        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/libc-cflags-before
+      ''
     )
 
     ##
