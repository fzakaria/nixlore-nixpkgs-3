From: "Virgile Quintin" <virgile.quintin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmon: init at 16g
Date: Mon, 01 Jan 2018 18:36:50 +0000
Message-ID: <33285.patch.375a9e75e5bb@nixpkgs.nixlore.dev>
In-Reply-To: <33285@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285/commits/375a9e75e5bbc466e07aee56487b227f871181c7
X-GitHub-Login: vquintin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     |  1 +
 pkgs/os-specific/linux/nmon/builder.sh  | 11 +++++++++++
 pkgs/os-specific/linux/nmon/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 4 files changed, 38 insertions(+)
 create mode 100644 pkgs/os-specific/linux/nmon/builder.sh
 create mode 100644 pkgs/os-specific/linux/nmon/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 4b9fc86f67d1..bfd301308f22 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -707,6 +707,7 @@
   volhovm = "Mikhail Volkhov <volhovm.cs@gmail.com>";
   volth = "Jaroslavas Pocepko <jaroslavas@volth.com>";
   vozz = "Oliver Hunt <oliver.huntuk@gmail.com>";
+  vquintin = "Virgile Quintin <virgile.quintin@gmail.com>";
   vrthra = "Rahul Gopinath <rahul@gopinath.org>";
   vyp = "vyp <elisp.vim@gmail.com>";
   wedens = "wedens <kirill.wedens@gmail.com>";
diff --git a/pkgs/os-specific/linux/nmon/builder.sh b/pkgs/os-specific/linux/nmon/builder.sh
new file mode 100644
index 000000000000..2672b0233020
--- /dev/null
+++ b/pkgs/os-specific/linux/nmon/builder.sh
@@ -0,0 +1,11 @@
+source $stdenv/setup
+
+CFLAGS="-g -O3 -Wall -D JFS -D GETUSER -D LARGEMEM"
+LDFLAGS="-lncurses -lm -g"
+
+cc -o nmon $src $CFLAGS $LDFLAGS -D X86
+
+mkdir -p $out/bin
+
+mv nmon $out/bin
+
diff --git a/pkgs/os-specific/linux/nmon/default.nix b/pkgs/os-specific/linux/nmon/default.nix
new file mode 100644
index 000000000000..ce33b4c172ff
--- /dev/null
+++ b/pkgs/os-specific/linux/nmon/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation rec {
+  name = "nmon-${version}";
+  version = "16g";
+
+  src = fetchurl {
+    url = "http://sourceforge.net/projects/nmon/files/lmon${version}.c";
+    sha256 = "127n8xvmg7byp42sm924mdr7hd3bsfsxpryzahl0cfsh7dlxv0ns";
+  };
+
+  builder = ./builder.sh;
+
+  buildInputs =
+    [ ncurses ];
+
+  meta = with stdenv.lib; {
+    description = "Nigel's performance Monitor for Linux";
+    homepage = http://nmon.sourceforge.net/pmwiki.php;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ vquintin ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c77658244dfc..f79fc74f8e69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12654,6 +12654,8 @@ with pkgs;
 
   linuxConsoleTools = callPackage ../os-specific/linux/consoletools { };
 
+  nmon = callPackage ../os-specific/linux/nmon { };
+
   openelec-dvb-firmware = callPackage ../os-specific/linux/firmware/openelec-dvb-firmware { };
 
   openiscsi = callPackage ../os-specific/linux/open-iscsi { };
