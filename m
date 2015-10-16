From: =?utf-8?q?Juho_=C3=96stman?= <juho.ostman@kapsi.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bcprov: init at 1.53
Date: Fri, 16 Oct 2015 20:05:54 +0000
Message-ID: <10424.patch.ed30ed4a0890@nixpkgs.nixlore.dev>
In-Reply-To: <10424@nixpkgs.nixlore.dev>
References: <10424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10424/commits/ed30ed4a089033aa57ce4511b294ee67a42e221c
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/bcprov/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/java/bcprov/default.nix

diff --git a/pkgs/development/libraries/java/bcprov/default.nix b/pkgs/development/libraries/java/bcprov/default.nix
new file mode 100644
index 000000000000..f1e793c27a9f
--- /dev/null
+++ b/pkgs/development/libraries/java/bcprov/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, unzip, jdk }:
+stdenv.mkDerivation rec {
+  name = "bcprov-jdk15on-153";
+  nativeBuildInputs = [ unzip jdk ];
+  src = fetchurl {
+    url = "http://www.bouncycastle.org/download/bcprov-jdk15on-153.tar.gz";
+    sha256 = "ef4a4fdb2777ee62a787304afe17c5401df869dc5d74cc5306f1270e3cb69615";
+  };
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
+    description = "A Java implementation of cryptographic algorithms";
+    homepage = "http://www.bouncycastle.org/java.html";
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a70dab70d55..903d9809ffa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5930,6 +5930,8 @@ let
 
   babl = callPackage ../development/libraries/babl { };
 
+  bcprov = callPackage ../development/libraries/java/bcprov { };
+
   beecrypt = callPackage ../development/libraries/beecrypt { };
 
   belle-sip = callPackage ../development/libraries/belle-sip { };
