From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] spai: init at 3.0
Date: Wed, 06 Feb 2019 19:26:59 +0000
Message-ID: <55358.patch.5b095f6fea2c@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/5b095f6fea2ce8bd46b3a371210ec5e95e68fbba
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/spai/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/spai/default.nix

diff --git a/pkgs/development/libraries/science/math/spai/default.nix b/pkgs/development/libraries/science/math/spai/default.nix
new file mode 100644
index 000000000000..8138a624771f
--- /dev/null
+++ b/pkgs/development/libraries/science/math/spai/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "spai";
+  version = "3.0-p1";
+
+  src = fetchurl {
+    url = "http://ftp.mcs.anl.gov/pub/petsc/externalpackages/spai-${version}.tar.gz";
+    sha256 = "13nadflrkanmw9v86z12kwwx63wys4k8s6iyaamx6apl8frxb708";
+  };
+
+  configurePhase = ''
+    substituteInPlace lib/Makefile \
+      --replace "include Makefile.in" ""
+  '';
+
+  buildPhase = ''
+    make -C lib
+  '';
+
+  installPhase = ''
+    mkdir -p $out/include
+    cp lib/*.h $out/include
+    mkdir -p $out/lib
+    cp lib/libspai.a $out/lib
+  '';
+
+  meta = {
+    description = "Sparse approximate inverse preconditioner";
+    homepage = https://bitbucket.org/petsc/pkg-spai;
+    platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.unfree;
+    maintainers = with stdenv.lib.maintainers; [ jamtrott ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43704c816262..27b3905f6ca9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12582,6 +12582,8 @@ in
 
   soundtouch = callPackage ../development/libraries/soundtouch {};
 
+  spai = callPackage ../development/libraries/science/math/spai { };
+
   spandsp = callPackage ../development/libraries/spandsp {};
 
   spaceship-prompt = callPackage ../shells/zsh/spaceship-prompt {};
