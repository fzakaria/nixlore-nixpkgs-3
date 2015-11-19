From: "Markus Wotringer" <markus@wotringer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] radamsa added
Date: Thu, 19 Nov 2015 00:17:40 +0000
Message-ID: <11137.patch.dc6d4fbb722a@nixpkgs.nixlore.dev>
In-Reply-To: <11137@nixpkgs.nixlore.dev>
References: <11137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11137/commits/dc6d4fbb722af490c5dce7a034574d671dda81a6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/radamsa/default.nix | 33 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/radamsa/default.nix

diff --git a/pkgs/applications/misc/radamsa/default.nix b/pkgs/applications/misc/radamsa/default.nix
new file mode 100644
index 000000000000..97c3730ffe5b
--- /dev/null
+++ b/pkgs/applications/misc/radamsa/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "radamsa-0.4";
+
+  src = fetchurl {
+    url = "http://haltp.org/download/radamsa-0.4.tar.gz";
+    sha256 = "1xs9dsrq6qrf104yi9x21scpr73crfikbi8q9njimiw5c1y6alrv";
+  };
+
+  buildInputs = [ stdenv.cc ];
+
+  buildPhase = ''
+    substitute Makefile Makefile \
+      --replace /usr $out
+    make bin/radamsa
+  '';
+
+  /*
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./bin/radamsa $out/bin
+    mkdir -p $out/share/
+  '';
+*/
+ 
+  meta = {
+    description = "A general purpose fuzzer";
+    homepage = https://github.com/aoh/radamsa.git;
+    maintainers = [ stdenv.lib.maintainers.markWot ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7337e8a2713..e81c4f58b5f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2822,6 +2822,8 @@ let
 
   quilt = callPackage ../development/tools/quilt { };
 
+  radamsa = callPackage ../applications/misc/radamsa { };
+  
   radvd = callPackage ../tools/networking/radvd { };
 
   ranger = callPackage ../applications/misc/ranger { };
