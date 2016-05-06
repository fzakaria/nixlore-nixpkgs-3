From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [PENDING] Add libuna which is a dependency of radare2
Date: Fri, 06 May 2016 14:31:59 +0000
Message-ID: <15272.patch.16b55ef45a78@nixpkgs.nixlore.dev>
In-Reply-To: <15272@nixpkgs.nixlore.dev>
References: <15272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15272/commits/16b55ef45a78194e9bc2e09d8dd7bfcf148a3040
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuna/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/libuna/default.nix

diff --git a/pkgs/development/libraries/libuna/default.nix b/pkgs/development/libraries/libuna/default.nix
new file mode 100644
index 000000000000..87da4916dfc8
--- /dev/null
+++ b/pkgs/development/libraries/libuna/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchurl, autoconf, automake, libtool, dos2unix, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "libuna";
+
+  src = fetchurl {
+    url = "https://github.com/libyal/libuna/archive/20150927.tar.gz";
+    sha256 = "0dyvsrbwy6hd6yli57rqpl4q1kfvvs40fvrm4ngna8fnhgvykvlb";
+  };
+
+  buildInputs = [ autoconf automake libtool dos2unix ];
+  nativeBuildInputs = [ pkgconfig ];
+
+  preConfigure = "dos2unix configure.ac; sh autogen.sh;";
+
+  meta = with lib; {
+    description = "Library to support Unicode and ASCII (byte string) conversions";
+    homepage = "https://github.com/libyal/libuna";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 473999b1a58c..9a4453dbd708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8209,6 +8209,8 @@ in
 
   libu2f-server = callPackage ../development/libraries/libu2f-server { };
 
+  libuna = callPackage ../development/libraries/libuna { };
+
   libunity = callPackage ../development/libraries/libunity { };
 
   libunistring = callPackage ../development/libraries/libunistring { };
