From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] MKSH (version R50d): New Package
Date: Sun, 18 Jan 2015 21:57:07 +0000
Message-ID: <5835.patch.58061d9ede1c@nixpkgs.nixlore.dev>
In-Reply-To: <5835@nixpkgs.nixlore.dev>
References: <5835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5835/commits/58061d9ede1c4f476bcd4c7f3a2753a4899fb7e3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MKSH is the MirBSD Korn Shell.
---
 pkgs/shells/mksh/default.nix    | 48 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/shells/mksh/default.nix

diff --git a/pkgs/shells/mksh/default.nix b/pkgs/shells/mksh/default.nix
new file mode 100644
index 000000000000..da797005be4f
--- /dev/null
+++ b/pkgs/shells/mksh/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, fetchurl, groff }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "mksh-${version}";
+  version = "R50d";
+
+  src = fetchurl {
+    urls = [
+      "http://www.mirbsd.org/MirOS/dist/mir/mksh/${name}.tgz"
+      "http://pub.allbsd.org/MirOS/dist/mir/mksh/${name}.tgz"
+    ];
+    sha256 = "10prcdffwziksq9sw96c1r09h4kg2zwznybrggzmjfa6l4k8h9m2";
+  };
+
+  buildInputs = [ groff ];
+
+  buildPhase = ''
+    mkdir build-dir/
+    cp mksh.1 dot.mkshrc build-dir/
+    cd build-dir/
+    sh ../Build.sh -c lto
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/man/man1 $out/share/mksh $out/bin
+    install -D -m 755 mksh $out/bin/mksh
+    install -D -m 644 mksh.1 $out/share/man/man1/mksh.1
+    install -D -m 644 mksh.cat1 $out/share/mksh/mksh.cat1
+    install -D -m 644 dot.mkshrc $out/share/mksh/mkshrc
+  '';
+
+  meta = {
+    description = "MirBSD Korn Shell";
+    longDescription = ''
+      The MirBSD Korn Shell is a DFSG-free and OSD-compliant (and OSI
+      approved) successor to pdksh, developed as part of the MirOS
+      Project as native Bourne/POSIX/Korn shell for MirOS BSD, but
+      also to be readily available under other UNIX(R)-like operating
+      systems.
+    '';
+    homepage = "https://www.mirbsd.org/mksh.htm";
+    licenses = "custom";
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b161bb73c7bd..1781808c1d19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3003,6 +3003,8 @@ let
     python = python27Full;
   };
 
+  mksh = callPackage ../shells/mksh { };
+
   tcsh = callPackage ../shells/tcsh { };
 
   rush = callPackage ../shells/rush { };
