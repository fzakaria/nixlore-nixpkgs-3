From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] standard-tar: init at 1.5.3 Also added myself to the maintainers list.
Date: Sat, 19 May 2018 13:38:30 +0000
Message-ID: <40771.patch.deae7721c521@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771/commits/deae7721c521c67510ffe4d65888ffc59f457471
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 ++++
 pkgs/tools/archivers/star/default.nix | 34 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/archivers/star/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6fd5c335ad1d..e391beb3eae3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4126,6 +4126,11 @@
     github = "wscott";
     name = "Wayne Scott";
   };
+  wucke13 = {
+    email = "info@wucke13.de";
+    github = "wucke13";
+    name = "Wucke";
+  };
   wyvie = {
     email = "elijahrum@gmail.com";
     github = "wyvie";
diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
new file mode 100644
index 000000000000..9a171d3568bd
--- /dev/null
+++ b/pkgs/tools/archivers/star/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "star-${version}";
+  version = "1.5.3";
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/s-tar/files/${name}.tar.gz";
+    sha256 = "1yii6p6x38r6w12s5yrdi08aij481jcg3xf8g738nmh0hqypbfl7";
+  };
+
+  preConfigure = "rm configure";
+  preBuild = "sed 's_/bin/__g' -i RULES/*";
+  makeFlags = [ "DESTDIR=$(out)" "INS_BASE=/ install"];
+  postInstall = ''
+  find $out/bin -type l -delete
+  rm -r $out/etc $out/include $out/sbin
+  '';
+
+  meta = {
+    description = "Star is a very fast tar like tape archiver with  improved functionality.";
+    longDescription = ''
+Star archives and extracts multiple files to and from a single file called a tarfile.
+A tarfile is usually a magnetic tape, but it can be any file.
+In all cases, appearance of a directory name refers to the files and (recursively) sub-directories of that directory.
+Star's actions are controlled by the mandatory command flags from the list below.
+The way star acts may be modified by additional options.
+Note that unpacking tar archives may be a security risk because star may overwrite existing files.
+    '';
+    homepage = http://cdrtools.sourceforge.net/private/star.html;
+    license = stdenv.lib.licenses.cddl;
+    maintainers = [ stdenv.lib.maintainers.wucke13 ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17613fbc67da..a2c4de45ceab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2138,6 +2138,8 @@ with pkgs;
 
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
+  standard-tar = callPackages ../tools/archivers/star {};
+
   tealdeer = callPackage ../tools/misc/tealdeer/default.nix { };
 
   uudeview = callPackage ../tools/misc/uudeview { };
