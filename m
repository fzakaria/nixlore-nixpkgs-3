From: =?utf-8?q?Juho_=C3=96stman?= <juho.ostman@kapsi.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bcpkix: init at 1.53
Date: Fri, 16 Oct 2015 20:05:56 +0000
Message-ID: <10424.patch.7650f8b5b5ac@nixpkgs.nixlore.dev>
In-Reply-To: <10424@nixpkgs.nixlore.dev>
References: <10424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10424/commits/7650f8b5b5ac62f47b5f3daa8ea2fc7a04c8b1f3
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/bcpkix/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/java/bcpkix/default.nix

diff --git a/pkgs/development/libraries/java/bcpkix/default.nix b/pkgs/development/libraries/java/bcpkix/default.nix
new file mode 100644
index 000000000000..bf2dbb568eb2
--- /dev/null
+++ b/pkgs/development/libraries/java/bcpkix/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, unzip, jdk, bcprov }:
+stdenv.mkDerivation rec {
+  name = "bcpkix-jdk15on-153";
+  nativeBuildInputs = [ unzip jdk ];
+  src = fetchurl {
+    url = "http://www.bouncycastle.org/download/bcpkix-jdk15on-153.tar.gz";
+    sha256 = "140b1b6a75171a0476e1f148946de01ccd0ae9025e14ff6b748846901efab151";
+  };
+  buildInputs = [ bcprov ];
+  buildPhase = "
+    unpackFile src.zip
+    find org -name 'test' -prune -o -name '*.java' -print0 | xargs -0 javac -encoding UTF-8
+    mkdir build
+    find org -name '*.class' -print0 | xargs -0 cp --parents -t build
+    jar cf ${name}.jar -C build .
+  ";
+  installPhase = ''
+    mkdir -p "$out/share/java";
+    cp ${name}.jar $out/share/java
+  '';
+  meta = {
+    description = "A Java implementation of PKIX/CMS/EAC/PKCS/OCSP/TSP/OPENSSL algorithms";
+    homepage = "http://www.bouncycastle.org/java.html";
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf8cff7f3dbd..f7b033984306 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5932,6 +5932,8 @@ let
 
   babl = callPackage ../development/libraries/babl { };
 
+  bcpkix = callPackage ../development/libraries/java/bcpkix { };
+
   bcprov = callPackage ../development/libraries/java/bcprov { };
 
   beecrypt = callPackage ../development/libraries/beecrypt { };
