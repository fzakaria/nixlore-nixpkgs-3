From: "Manish Kukreja" <mkukreja@adhb.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] added wfdb (for macOS)
Date: Mon, 16 Mar 2020 02:44:06 +0000
Message-ID: <82706.patch.5c5bcbcad57e@nixpkgs.nixlore.dev>
In-Reply-To: <82706@nixpkgs.nixlore.dev>
References: <82706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82706/commits/5c5bcbcad57e5cbec296af455ea5cb22f8a05a28
X-GitHub-Login: maksteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wfdb/builder.sh  | 17 +++++++++++++++++
 pkgs/tools/misc/wfdb/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/wfdb/builder.sh
 create mode 100644 pkgs/tools/misc/wfdb/default.nix

diff --git a/pkgs/tools/misc/wfdb/builder.sh b/pkgs/tools/misc/wfdb/builder.sh
new file mode 100644
index 000000000000..4fda65e51eff
--- /dev/null
+++ b/pkgs/tools/misc/wfdb/builder.sh
@@ -0,0 +1,17 @@
+set -e
+unset PATH
+for p in $buildInputs; do
+  export PATH=$p/bin${PATH:+:}$PATH
+done
+
+tar -xzf $src
+
+for d in *; do
+  if [ -d "$d" ]; then
+    cd "$d"
+    break
+  fi
+done
+
+./configure --prefix=$out
+make install
diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
new file mode 100644
index 000000000000..27abd7ad23e7
--- /dev/null
+++ b/pkgs/tools/misc/wfdb/default.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchurl, gnutar, gzip, gnumake, coreutils, gawk, gnused, gnugrep, bash, clang, which}:
+stdenv.mkDerivation {
+  name = "wfdb";
+  builder = "${bash}/bin/bash";
+  args = [ ./builder.sh ];
+  gcc = clang;
+  binutils = clang.bintools.bintools_bin;
+  buildInputs = [ gnutar gzip gnumake coreutils gawk gnused gnugrep which clang clang.bintools.bintools_bin ];
+  src = fetchurl{
+        url = https://archive.physionet.org/physiotools/wfdb.tar.gz;
+        sha256 = "6a76da12746a51bfcd1a87461c9578b6eef741933c83d7a5e5b16f605b44afdc";
+  };
+  system = builtins.currentSystem;
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 531b8dc2d8a8..45ef2acf0dd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3068,6 +3068,8 @@ in
 
   wob = callPackage ../tools/misc/wob { };
 
+  wfdb = callPackage ../tools/misc/wfdb { };
+
   xob = callPackage ../tools/X11/xob { };
 
   z-lua = callPackage ../tools/misc/z-lua { };
