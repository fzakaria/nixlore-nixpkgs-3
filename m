From: "Ben Booth" <benwbooth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] jade: init at 1.2.1
Date: Thu, 14 Apr 2016 17:44:31 +0000
Message-ID: <14697.patch.d57d7ba9e708@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697/commits/d57d7ba9e7084328be3392464efbaaf8b66c1f7f
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/sgml/jade/default.nix | 41 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/text/sgml/jade/default.nix

diff --git a/pkgs/tools/text/sgml/jade/default.nix b/pkgs/tools/text/sgml/jade/default.nix
new file mode 100644
index 000000000000..2324e4a70d3c
--- /dev/null
+++ b/pkgs/tools/text/sgml/jade/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, pkgs, gcc, gzip, gnum4 }:
+
+stdenv.mkDerivation (rec {
+  name = "jade";
+  version = "1.2.1";
+  debpatch = "47.3";
+
+  src = fetchurl {
+    url = "ftp://ftp.jclark.com/pub/${name}/${name}-${version}.tar.gz";
+    sha256 = "84e2f8a2a87aab44f86a46b71405d4f919b219e4c73e03a83ab6c746a674b187";
+  };
+
+  patchsrc =  fetchurl {
+    url = "http://ftp.debian.org/debian/pool/main/j/jade/jade_${version}-${debpatch}.diff.gz";
+    sha256 = "8e94486898e3503308805f856a65ba5b499a6f21994151270aa743de48305464";
+  };
+
+  enableParallelBuilding = false;
+  buildInputs = [ gcc gzip gnum4 ];
+
+  preConfigure = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    gzip -cd "$patchsrc" | patch -p1
+    export CXXFLAGS="$CXXFLAGS -fpermissive"
+    chmod 755 configure
+  '';
+
+  installPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    install -d -m755 "$out"/lib
+    make DESTDIR="$out" install
+    mv "$out/bin/sx" "$out/bin/sgml2xml"
+  '';
+
+  meta = {
+    description = "James Clark's DSSSL Engine";
+    license = "custom";
+    homepage = http://www.jclark.com/jade/;
+    maintainers = with stdenv.lib.maintainers; [ benwbooth ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c56eb7ec36d..8ae94c8d7473 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2038,6 +2038,8 @@ in
 
   jaaa = callPackage ../applications/audio/jaaa { };
 
+  jade = callPackage ../tools/text/sgml/jade { };
+
   jd-gui = callPackage_i686 ../tools/security/jd-gui { };
 
   jdiskreport = callPackage ../tools/misc/jdiskreport { };
