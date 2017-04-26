From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenvLinux: Use fake-uname in builds for purity
Date: Wed, 26 Apr 2017 10:18:59 +0000
Message-ID: <25240.patch.d48e5a631edd@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240/commits/d48e5a631eddcdc51d4e96f4b5c557e9e8434c34
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has two purity advantages:

- This makes `uname -m` return the processor architecture we're building
  for, not the architecture the build is running on. This mainly
  affects ARM, where we want to build armv6l packages on an armv7l
  package. The v7 processors are very capable of executing v6 code,
  but many build systems will look at `uname -m` and decide to do
  different things based on the result. Examples:
    - coreutils & openssl both add some ARMv7-specific FPU optimization
      flags to gcc's command line which causes the binaries to SIGILL
      on ARMv6 processors.
    - The emacs, perl & ruby builds  create machine-specific directories
      like `$out/libexec/emacs/25.1/armv6l-unknown-linux-gnueabihf`
  Both of these are now fixed. And no, unlike PER_LINUX32 (which
  makes `uname -m` report `i686` when run on x86_64) there is no kernel
  option to achieve the same thing for returning armv6l on a ARMv7.

- Some packages like Xorg capture the kernel version where the build
  was done (it prints "Build Operating System: Linux 4.4.45 x86_64"
  to the logs). This improves binary reproducibility of such packages.
---
 pkgs/stdenv/linux/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 9985647ad965..171dd7a836aa 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -141,6 +141,7 @@ in
         '';
       };
       gcc-unwrapped = bootstrapTools;
+      bash = bootstrapTools;
       binutils = bootstrapTools;
       coreutils = bootstrapTools;
       gnugrep = bootstrapTools;
@@ -167,7 +168,7 @@ in
       binutils = super.binutils.override { gold = false; };
       inherit (prevStage)
         ccWrapperStdenv
-        glibc gcc-unwrapped coreutils gnugrep;
+        bash fake-uname glibc gcc-unwrapped coreutils gnugrep;
 
       # A threaded perl build needs glibc/libpthread_nonshared.a,
       # which is not included in bootstrapTools, so disable threading.
@@ -176,6 +177,7 @@ in
       # top-level pkgs as an override either.
       perl = super.perl.override { enableThreading = false; };
     };
+    extraBuildInputs = [ prevStage.fake-uname ];
   })
 
 
@@ -188,10 +190,11 @@ in
     overrides = self: super: {
       inherit (prevStage)
         ccWrapperStdenv
-        binutils gcc-unwrapped coreutils gnugrep
+        binutils bash fake-uname gcc-unwrapped coreutils gnugrep
         perl paxctl gnum4 bison;
       # This also contains the full, dynamically linked, final Glibc.
     };
+    extraBuildInputs = [ prevStage.fake-uname ];
   })
 
 
@@ -205,7 +208,7 @@ in
     overrides = self: super: rec {
       inherit (prevStage)
         ccWrapperStdenv
-        binutils glibc coreutils gnugrep
+        binutils bash fake-uname glibc coreutils gnugrep
         perl patchelf linuxHeaders gnum4 bison;
       # Link GCC statically against GMP etc.  This makes sense because
       # these builds of the libraries are only used by GCC, so it
@@ -218,7 +221,7 @@ in
         isl = isl_0_14;
       };
     };
-    extraBuildInputs = [ prevStage.patchelf prevStage.paxctl ] ++
+    extraBuildInputs = [ prevStage.fake-uname prevStage.patchelf prevStage.paxctl ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (system == "aarch64-linux") prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
@@ -248,7 +251,7 @@ in
         shell = self.bash + "/bin/bash";
       };
     };
-    extraBuildInputs = [ prevStage.patchelf prevStage.xz ] ++
+    extraBuildInputs = [ prevStage.fake-uname prevStage.patchelf prevStage.xz ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (system == "aarch64-linux") prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
@@ -278,7 +281,7 @@ in
       initialPath =
         ((import ../common-path.nix) {pkgs = prevStage;});
 
-      extraBuildInputs = [ prevStage.patchelf prevStage.paxctl ] ++
+      extraBuildInputs = [ prevStage.fake-uname prevStage.patchelf prevStage.paxctl ] ++
         # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
         lib.optional (system == "aarch64-linux") prevStage.updateAutotoolsGnuConfigScriptsHook;
 
@@ -306,7 +309,7 @@ in
         gcc = cc;
 
         inherit (prevStage)
-          gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
+          gzip bzip2 xz bash binutils coreutils diffutils fake-uname findutils gawk
           glibc gnumake gnused gnutar gnugrep gnupatch patchelf
           attr acl paxctl zlib pcre;
       };
