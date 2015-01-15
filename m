From: =?utf-8?q?Ragnar_Dahl=C3=A9n?= <r.dahlen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Clojure: boot: Add new derivation for boot build tooling
Date: Thu, 15 Jan 2015 14:48:26 +0000
Message-ID: <5783.patch.aaa6d7930077@nixpkgs.nixlore.dev>
In-Reply-To: <5783@nixpkgs.nixlore.dev>
References: <5783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5783/commits/aaa6d7930077eb2b1c1303d1da730a0b79e1fc65
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/boot/builder.sh      | 13 +++++++++
 .../tools/build-managers/boot/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/boot/builder.sh
 create mode 100644 pkgs/development/tools/build-managers/boot/default.nix

diff --git a/pkgs/development/tools/build-managers/boot/builder.sh b/pkgs/development/tools/build-managers/boot/builder.sh
new file mode 100644
index 000000000000..a60733089204
--- /dev/null
+++ b/pkgs/development/tools/build-managers/boot/builder.sh
@@ -0,0 +1,13 @@
+source $stdenv/setup
+
+boot_bin=$out/bin/boot
+
+mkdir -pv $(dirname $boot_bin)
+cp -v $src $boot_bin
+chmod -v 755 $boot_bin
+
+patchShebangs $boot_bin
+
+wrapProgram $boot_bin \
+            --set JAVA_HOME "${jdk}" \
+            --prefix PATH ":" "${jdk}/bin"
diff --git a/pkgs/development/tools/build-managers/boot/default.nix b/pkgs/development/tools/build-managers/boot/default.nix
new file mode 100644
index 000000000000..ccc7e326fd77
--- /dev/null
+++ b/pkgs/development/tools/build-managers/boot/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, makeWrapper, jdk }:
+
+stdenv.mkDerivation rec {
+  version = "2.0.0-rc8";
+  name = "boot-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/boot-clj/boot/releases/download/${version}/boot.sh";
+    sha256 = "1jqj04f33prb6nqsv7mffwdnz47ppi3szsbdzphjx8xzz394nl7j";
+  };
+
+  inherit jdk;
+  
+  builder = ./builder.sh;
+
+  buildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ jdk ];
+
+  meta = {
+    description = "Build tooling for Clojure";
+    homepage = http://boot-clj.com/;
+    license = stdenv.lib.licenses.epl10;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+    maintainers = [ stdenv.lib.maintainers.ragge ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 145c111be717..bdbce5d0cd22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -659,6 +659,8 @@ let
 
   boost-build = callPackage ../development/tools/boost-build { };
 
+  boot = callPackage ../development/tools/build-managers/boot { };
+
   bootchart = callPackage ../tools/system/bootchart { };
 
   boxfs = callPackage ../tools/filesystems/boxfs { };
