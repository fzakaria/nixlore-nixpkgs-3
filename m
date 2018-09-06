From: "Jon Magoon" <js.magoon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arrayfire: init at 3.6.1
Date: Thu, 06 Sep 2018 04:40:25 +0000
Message-ID: <46133.patch.98a771729102@nixpkgs.nixlore.dev>
In-Reply-To: <46133@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133/commits/98a771729102fcc9c50bb13ceb2a7cb523721771
X-GitHub-Login: jmagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../libraries/arrayfire/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/arrayfire/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bd266dda300c..c3a463f766a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1902,6 +1902,11 @@
     github = "jluttine";
     name = "Jaakko Luttinen";
   };
+  jmagoon = {
+    email = "js.magoon@gmail.com";
+    github = "jmagoon";
+    name = "Jon Magoon";
+  };
   jmettes = {
     email = "jonathan@jmettes.com";
     github = "jmettes";
diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
new file mode 100644
index 000000000000..06801cb72bf5
--- /dev/null
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -0,0 +1,26 @@
+{  stdenv, lib, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "3.6.1";
+  name = "arrayfire-${version}";
+  src = fetchurl {
+    url = "http://arrayfire.s3.amazonaws.com/3.6.1/ArrayFire-v3.6.1_Linux_x86_64.sh";
+    sha256 = "14qsdbq2yz5bmj5zg4y8sb9pybz2h41zsc3fqv9nhmfmllb004gc";
+  };
+
+  phases = "installPhase";
+
+  installPhase = ''
+    bash ${src} --include-subdirs --prefix=$out
+    cd $out && mv arrayfire/* .
+    rm -rf arrayfire
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Multiplatform library for parallel GPU computation";
+    homepage = http://www.arrayfire.com/;
+    maintainers = with maintainers; [ "jmagoon" ];
+    license = licenses.cc-by-40;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26409db6d01d..a39feb6b1530 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8897,6 +8897,8 @@ with pkgs;
 
   armadillo = callPackage ../development/libraries/armadillo {};
 
+  arrayfire = callPackage ../development/libraries/arrayfire {};
+
   arrow-cpp = callPackage ../development/libraries/arrow-cpp {};
 
   assimp = callPackage ../development/libraries/assimp { };
