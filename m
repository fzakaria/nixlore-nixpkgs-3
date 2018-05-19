From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Changed naming to be consistent to `s-tar`
Date: Sat, 19 May 2018 13:38:32 +0000
Message-ID: <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771/commits/d09580c3c9162c0261709300c1ff50a8253e583a
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/s-tar/default.nix | 35 ++++++++++++++++++++++++++
 pkgs/tools/archivers/star/default.nix  | 35 --------------------------
 pkgs/top-level/all-packages.nix        |  2 +-
 3 files changed, 36 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/tools/archivers/s-tar/default.nix
 delete mode 100644 pkgs/tools/archivers/star/default.nix

diff --git a/pkgs/tools/archivers/s-tar/default.nix b/pkgs/tools/archivers/s-tar/default.nix
new file mode 100644
index 000000000000..de25d00cf21a
--- /dev/null
+++ b/pkgs/tools/archivers/s-tar/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "s-tar-${version}";
+  version = "1.5.3";
+  src = fetchurl {
+    url = "mirror://sourceforge/s-tar/star-${version}.tar.bz2";
+    sha256 = "0nsg3adv8lwqsbizicgmyxx8w26d1f4almprkcb08cd87s1l40q7";
+  };
+
+  preConfigure = "rm configure";
+  preBuild = "sed 's_/bin/__g' -i RULES/*";
+  makeFlags = [ "GMAKE_NOWARN=true" ];
+  installFlags = [ "DESTDIR=$(out)" "INS_BASE=/" ];
+  postInstall = ''
+    find $out/bin -type l -delete
+    rm -r $out/etc $out/include $out/sbin
+  '';
+
+  meta = {
+    description = "A very fast tar like tape archiver with improved functionality";
+    longDescription = ''
+      Star archives and extracts multiple files to and from a single file called a tarfile.
+      A tarfile is usually a magnetic tape, but it can be any file.
+      In all cases, appearance of a directory name refers to the files and (recursively) sub-directories of that directory.
+      Star's actions are controlled by the mandatory command flags from the list below.
+      The way star acts may be modified by additional options.
+      Note that unpacking tar archives may be a security risk because star may overwrite existing files.
+    '';
+    homepage = http://cdrtools.sourceforge.net/private/star.html;
+    license = stdenv.lib.licenses.cddl;
+    maintainers = [ stdenv.lib.maintainers.wucke13 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
deleted file mode 100644
index e2e7b07e96d4..000000000000
--- a/pkgs/tools/archivers/star/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "star-${version}";
-  version = "1.5.3";
-  src = fetchurl {
-    url = "mirror://sourceforge/s-tar/${name}.tar.bz2";
-    sha256 = "0nsg3adv8lwqsbizicgmyxx8w26d1f4almprkcb08cd87s1l40q7";
-  };
-
-  preConfigure = "rm configure";
-  preBuild = "sed 's_/bin/__g' -i RULES/*";
-  makeFlags = [ "GMAKE_NOWARN=true" ];
-  installFlags = [ "DESTDIR=$(out)" "INS_BASE=/" ];
-  postInstall = ''
-    find $out/bin -type l -delete
-    rm -r $out/etc $out/include $out/sbin
-  '';
-
-  meta = {
-    description = "A very fast tar like tape archiver with improved functionality";
-    longDescription = ''
-      Star archives and extracts multiple files to and from a single file called a tarfile.
-      A tarfile is usually a magnetic tape, but it can be any file.
-      In all cases, appearance of a directory name refers to the files and (recursively) sub-directories of that directory.
-      Star's actions are controlled by the mandatory command flags from the list below.
-      The way star acts may be modified by additional options.
-      Note that unpacking tar archives may be a security risk because star may overwrite existing files.
-    '';
-    homepage = http://cdrtools.sourceforge.net/private/star.html;
-    license = stdenv.lib.licenses.cddl;
-    maintainers = [ stdenv.lib.maintainers.wucke13 ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c4de45ceab..d63068bd9f00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2138,7 +2138,7 @@ with pkgs;
 
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
-  standard-tar = callPackages ../tools/archivers/star {};
+  s-tar = callPackages ../tools/archivers/s-tar {};
 
   tealdeer = callPackage ../tools/misc/tealdeer/default.nix { };
 
