From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grub2: fix cross-musl build and avoid leaking build bash
Date: Wed, 25 Nov 2026 11:46:58 +0000
Message-ID: <593013.patch.0ac7ef2f22df@nixpkgs.nixlore.dev>
In-Reply-To: <593013@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013/commits/0ac7ef2f22df683e92d022da8708e5e4f5e5e559
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 604583aa14d4..9d0760b0e267 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -189,6 +189,10 @@ stdenv.mkDerivation rec {
         ''
     }
 
+    # BUILD_SHEBANG points to the build platform's shell; modinfo.sh is installed for the host
+    substituteInPlace grub-core/modinfo.sh.in \
+      --replace-fail '#!@BUILD_SHEBANG@' '#!${runtimeShell}'
+
     GNULIB_REVISION=$(. bootstrap.conf; echo $GNULIB_REVISION)
     if [ "$GNULIB_REVISION" != ${gnulib.rev} ]; then
       echo "This version of GRUB requires a different gnulib revision!"
@@ -265,7 +269,7 @@ stdenv.mkDerivation rec {
 
     ./bootstrap --no-git --gnulib-srcdir=${gnulib}
 
-    substituteInPlace ./configure --replace-fail '/usr/share/fonts' '${unifont}/share/fonts'
+    substituteInPlace ./configure --replace-fail '/usr/share/fonts' '${buildPackages.unifont}/share/fonts'
   ''
   # build-grub-mkfont is built & run during build, need to find freetype for buildPlatform
   + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
@@ -277,7 +281,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-grub-mount" # dep of os-prober
   ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
     # grub doesn't do cross-compilation as usual and tries to use unprefixed
     # tools to target the host. Provide toolchain information explicitly for
     # cross builds.
@@ -289,6 +293,8 @@ stdenv.mkDerivation rec {
     "TARGET_RANLIB=${stdenv.cc.targetPrefix}ranlib"
     "TARGET_STRIP=${stdenv.cc.targetPrefix}strip"
   ]
+  # gnulib's getopt-cdefs.h includes <sys/cdefs.h>, whose musl compat header emits a #warning
+  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-werror"
   ++ lib.optional zfsSupport "--enable-libzfs"
   ++ lib.optionals efiSupport [
     "--with-platform=efi"
@@ -329,8 +335,6 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     # We have to do this or else closure size balloons up
-
-    patchShebangs $out/lib/grub/*/modinfo.sh
     sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
   '';
 
