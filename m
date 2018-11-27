From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minc2_simple: init at 2018-12-20
Date: Tue, 27 Nov 2018 05:16:10 +0000
Message-ID: <51094.patch.c6ba26f5b04e@nixpkgs.nixlore.dev>
In-Reply-To: <51094@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094/commits/c6ba26f5b04ee94488ecd348f42346daff4ce1fe
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/minc2-simple/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/minc2-simple/default.nix

diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
new file mode 100644
index 000000000000..b685ea44f0bf
--- /dev/null
+++ b/pkgs/development/libraries/minc2-simple/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, cmake, libminc }:
+
+stdenv.mkDerivation rec {
+  version  = "2018-12-20";
+  name     = "minc2-simple-${version}";
+
+  src = fetchFromGitHub {
+    owner  = "vfonov";
+    repo   = "minc2-simple";
+    rev    = "e04414eb74052d8a6f9fb4bedda7f0894e86ac82";
+    sha256 = "1miy942ibbcikg0k45d7342ags2gpr29rvhvspwxqgv2jnpcwg05";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libminc ];
+
+  cmakeFlags = [ "-DBUILD_TESTING=OFF" "-DLIBMINC_DIR=${libminc}/lib/" ];
+
+  # no cmake 'install' target
+  installPhase = ''
+    mkdir -p $out/lib
+    cp src/*.a src/*.so $out/lib
+  '';
+
+  # tests don't actually run automatically, e.g., missing input files
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/vfonov/minc2-simple";
+    description = "Simple interface to the libminc medical imaging library";
+    maintainers = with maintainers; [ bcdarwin ];
+    platforms = platforms.linux;
+    license   = licenses.free;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1977b4fb7aa..ebad614b8356 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21186,6 +21186,8 @@ with pkgs;
 
   kallisto = callPackage ../applications/science/biology/kallisto { };
 
+  minc2_simple = callPackage ../development/libraries/minc2-simple { };
+
   mirtk = callPackage ../development/libraries/science/biology/mirtk { };
 
   muscle = callPackage ../applications/science/biology/muscle { };
