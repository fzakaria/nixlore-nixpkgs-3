From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keeperrl: init at alpha24
Date: Thu, 12 Jul 2018 11:39:04 +0000
Message-ID: <43409.patch.381cb9d0ac58@nixpkgs.nixlore.dev>
In-Reply-To: <43409@nixpkgs.nixlore.dev>
References: <43409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43409/commits/381cb9d0ac58add1d6e8e813089e69cb856d9803
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/keeperrl/default.nix           | 46 +++++++++++++++++++++++
 pkgs/games/keeperrl/makefile_cflags.patch | 11 ++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/games/keeperrl/default.nix
 create mode 100644 pkgs/games/keeperrl/makefile_cflags.patch

diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
new file mode 100644
index 000000000000..3599639e0b66
--- /dev/null
+++ b/pkgs/games/keeperrl/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchFromGitHub, SDL2, SDL2_image, openal, libvorbis, zlib, curl,
+  libGL, makeWrapper, boost }:
+
+stdenv.mkDerivation rec {
+  name = "keeperrl-${version}";
+  version = "alpha24";
+
+  src = fetchFromGitHub {
+    owner = "miki151";
+    repo = "keeperrl";
+    rev = "${version}";
+    sha256 = "00vpq4njdl8hqndjvx2r0w0azz9lfil4qg1rlhj3y9qvc1i0xwwn";
+  };
+
+  patches = [ ./makefile_cflags.patch ];
+
+  buildInputs = [
+    SDL2 SDL2_image openal libvorbis zlib curl libGL makeWrapper
+  ] ++ stdenv.lib.optional stdenv.isDarwin boost ;
+
+  makeFlags = [ "OPT=true" "RELEASE=true" ];
+
+  CFLAGS = "-I${SDL2.dev}/include/SDL2";
+
+  installPhase = ''
+    mkdir -p $out/keeperrl
+    mkdir -p $out/bin
+    cp ./keeper $out/bin/
+    cp -r data_contrib data_free  $out/keeperrl
+    wrapProgram $out/bin/keeper \
+      --run 'mkdir -p $HOME/.keeperrl' \
+      --run 'cd $HOME/.keeperrl' \
+      --run "rm data_free || true" \
+      --run "rm data_contrib || true" \
+      --run "ln -s $out/keeperrl/data_free ." \
+      --run "ln -s $out/keeperrl/data_contrib ."
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://keeperrl.com/;
+    description = "Ambitious dungeon builder with roguelike elements";
+    maintainers = with maintainers; [ rardiol ];
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/games/keeperrl/makefile_cflags.patch b/pkgs/games/keeperrl/makefile_cflags.patch
new file mode 100644
index 000000000000..4022a2009558
--- /dev/null
+++ b/pkgs/games/keeperrl/makefile_cflags.patch
@@ -0,0 +1,11 @@
+--- a/Makefile
+--- b/Makefile
+@@ -4,7 +4,7 @@
+ RPATH = .
+ endif
+ 
+-CFLAGS = -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags -ftemplate-depth=512
++CFLAGS += -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags -ftemplate-depth=512
+ 
+ ifndef GCC
+ GCC = g++
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d652824d8b9c..b500fc479140 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19359,6 +19359,8 @@ with pkgs;
 
   ja2-stracciatella = callPackage ../games/ja2-stracciatella { };
 
+  keeperrl = callPackage ../games/keeperrl { };
+
   klavaro = callPackage ../games/klavaro {};
 
   kobodeluxe = callPackage ../games/kobodeluxe { };
