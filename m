From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: clean up make-rules, rc and compiler flag substitutions
Date: Sun, 20 Dec 2026 21:30:12 +0000
Message-ID: <605227.patch.93ccc8408d67@nixpkgs.nixlore.dev>
In-Reply-To: <605227@nixpkgs.nixlore.dev>
References: <605227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605227/commits/93ccc8408d67c023912c32bedc8de3fda04c7d57
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid installing patch backup files, build rc without a compiler
and limit -fret-clean substitutions to the affected Makefiles.

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/libcMinimal/package.nix    |  2 +-
 .../bsd/openbsd/pkgs/make-rules/package.nix     |  9 ++++++++-
 .../os-specific/bsd/openbsd/pkgs/rc/package.nix | 17 ++++++++++++-----
 .../bsd/openbsd/pkgs/rtld/package.nix           |  2 +-
 4 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
index c4cfab61fec7..2d8a6317e225 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
@@ -76,7 +76,7 @@ mkDerivation {
 
   # -fret-clean requires OpenBSD-specific patches to the compiler.
   postPatch = ''
-    find . -type f -exec sed -i 's/-fret-clean//g' {} \;
+    substituteInPlace lib/libc/arch/amd64/Makefile.inc --replace-fail '-fret-clean' ""
   '';
 
   postInstall = ''
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
index 7e8a36ada14b..23fbdaed2deb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
@@ -13,6 +13,11 @@ mkDerivation {
 
   dontBuild = true;
 
+  patchFlags = [
+    "-p1"
+    "--no-backup-if-mismatch"
+  ];
+
   patches = [
     # Use `$AR` not hardcoded `ar`
     (fetchpatch {
@@ -39,7 +44,9 @@ mkDerivation {
   '';
 
   installPhase = ''
-    cp -r share/mk $out
+    runHook preInstall
+    cp -r share/mk "$out"
+    runHook postInstall
   '';
 
   meta.platforms = lib.platforms.unix;
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
index bb358eb5e7ee..d3c5c94c9cb9 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
@@ -1,5 +1,6 @@
 {
   mkDerivation,
+  bsdSetupHook,
 }:
 mkDerivation {
   pname = "rc";
@@ -10,12 +11,18 @@ mkDerivation {
     ./binsh-is-bash.patch
   ];
 
-  buildPhase = ":";
+  noCC = true;
+  nativeBuildInputs = [ bsdSetupHook ];
+  dontBuild = true;
+  skipIncludesPhase = true;
 
   installPhase = ''
-    mkdir -p $out/etc/rc.d
-    cp rc netstart protocols services $out/etc
-    cp rc.d/rc.subr $out/etc/rc.d
-    chmod +x $out/etc/rc
+    runHook preInstall
+
+    install -Dm755 rc "$out/etc/rc"
+    install -Dm644 -t "$out/etc" netstart protocols services
+    install -Dm644 rc.d/rc.subr "$out/etc/rc.d/rc.subr"
+
+    runHook postInstall
   '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
index 975094af9210..c4579344542d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
@@ -21,7 +21,7 @@ mkDerivation {
 
   # -fret-clean requires OpenBSD-specific patches to the compiler.
   postPatch = ''
-    find . -type f -exec sed -i 's/-fret-clean//g' {} \;
+    substituteInPlace libexec/ld.so/amd64/Makefile.inc --replace-fail '-fret-clean' ""
   '';
 
   # DESTDIR is overridden in bsdSetupHook, just fixup afterwards
