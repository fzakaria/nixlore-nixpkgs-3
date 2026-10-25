From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/8]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_types_?= =?utf-8?q?on_32=E2=80=90bit_platforms?=
Date: Sun, 25 Oct 2026 06:37:59 +0000
Message-ID: <578642.patch.46e7b55f0168@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/46e7b55f01680c6a3bb2eebf5a0cf0b35c1991d9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063759.xx4bLOGH8wjVSXBBukDdjKQXP4Bq6iwwcuAF3ttczuI@z>

This is going to be such a great commit message when it’s
written. Seriously you’re hardly going to believe it. It’ll be
like, wow, this is such a good idea that I’m hitting the merge
button immediately. Retroactively, even. By the time you are reading
the commit message you will have already merged it into Nixpkgs
forever. It’ll be 2038 and everything will be great and it’ll
all be thanks to you.
---
 pkgs/build-support/cc-wrapper/add-flags.sh | 4 ++++
 pkgs/build-support/cc-wrapper/default.nix  | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 4b9f71af4eab..340fdd8e5dc6 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -51,6 +51,10 @@ if [ -e @out@/nix-support/cc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
+if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags-before ]; then
+    NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
+fi
+
 if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 96671a6ea383..4480c90c3fb3 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -783,6 +783,12 @@ stdenvNoCC.mkDerivation {
       + optionalString includeFortifyHeaders' ''
         include "${fortifyIncludeFlag}" "${fortify-headers}/include" >> $out/nix-support/libc-cflags
       ''
+      # Hey, don’t merge this until Emily has written a really great
+      # comment here. It would be so embarrassing. Seriously, do you
+      # want this to end up in the Git log for all of eternity?
+      + optionalString (targetPlatform.libc == "glibc" && targetPlatform.is32bit) ''
+        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/libc-cflags-before
+      ''
     )
 
     ##
