From: "Dries Van Daele" <dries_van_daele@telenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added package dsharp
Date: Wed, 18 Dec 2013 13:51:32 +0000
Message-ID: <1396.patch.02f3de429712@nixpkgs.nixlore.dev>
In-Reply-To: <1396@nixpkgs.nixlore.dev>
References: <1396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1396/commits/02f3de429712c1fb8dd571000d40e4b2d2508210
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dsharp/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/compilers/dsharp/default.nix

diff --git a/pkgs/development/compilers/dsharp/default.nix b/pkgs/development/compilers/dsharp/default.nix
new file mode 100644
index 000000000000..41a73d6b8b0b
--- /dev/null
+++ b/pkgs/development/compilers/dsharp/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, gmp, unzip, pkgconfig } :
+
+stdenv.mkDerivation rec {
+  pname = "dsharp";
+  date = "2013-12-02";
+  name = "${pname}-${date}";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/haz/dsharp/get/5922bcae9a7f.zip";
+    sha256 = "0cfbjah4lsij9v2lp1pbq42wyyzf2y0dmlm75i4yjn7vqp6iq32d";
+  };
+
+  buildInputs = [unzip gmp pkgconfig];
+
+  preBuild = ''
+    cp Makefile_gmp Makefile
+    sed -e "s@/usr/lib@$out/lib@g" -i Makefile
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    cp dsharp $out/bin/
+    
+    mkdir $out/src/
+    cp -r src $out/
+  '';
+
+  meta = {
+    description = "a CNF to d-DNNF compiler";
+    homepage = "http://www.haz.ca/academic.html";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.algorith ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe463051fbcc..0df4bb58c5ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2775,6 +2775,8 @@ let
     inherit cmake;
   };
 
+  dsharp = callPackage ../development/compilers/dsharp {};
+
   fsharp = callPackage ../development/compilers/fsharp {};
 
   go_1_0 = callPackage ../development/compilers/go { };
