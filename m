From: =?utf-8?q?R=C4=83zvan_Flavius_Panda?= <razvan.panda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Freeplane: init at 1.6.13
Date: Thu, 08 Feb 2018 21:45:53 +0000
Message-ID: <34752.patch.895d7a3b3bed@nixpkgs.nixlore.dev>
In-Reply-To: <34752@nixpkgs.nixlore.dev>
References: <34752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34752/commits/895d7a3b3bedb411382df8084145d00ed6da7caa
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/freeplane/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +-
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/freeplane/default.nix

diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
new file mode 100644
index 000000000000..48b133404e38
--- /dev/null
+++ b/pkgs/applications/misc/freeplane/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, jdk, jre, gradle, git, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "freeplane-1.6.13";
+
+  src = fetchFromGitHub {
+    owner = "freeplane";
+    repo = "freeplane";
+    rev = "d0767ea431177cbd58929901afb1e9938e4756bf";
+    sha256 = "0lcr968xvj1zl5v33ih243lyd82gfh7hplj3drdsdi5rh6d2a57y";
+  };
+
+  buildInputs = [ jdk gradle git makeWrapper ];
+
+  buildPhase = ''
+    export GRADLE_USER_HOME="/tmp"
+    gradle dist
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,nix-support}
+    cp -r BIN $out/nix-support
+    sed -i 's/which/type -p/' $out/nix-support/BIN/freeplane.sh
+
+    makeWrapper $out/nix-support/BIN/freeplane.sh $out/bin/freeplane --set JAVA_HOME ${jre}
+    chmod +x $out/nix-support/BIN/freeplane.sh
+
+    mkdir $out/share
+    mkdir $out/share/applications
+    mkdir $out/share/icons
+    cp freeplane/resources/linux/freeplane.desktop $out/share/applications
+    cp freeplane/resources/images/Freeplane_app_menu_128.png $out/share/icons/freeplane.png
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Mind-mapping software";
+    homepage = https://www.freeplane.org/wiki/index.php/Home;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b29b62913ac..5084294a054f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15295,6 +15295,8 @@ with pkgs;
 
   freenet = callPackage ../applications/networking/p2p/freenet { };
 
+  freeplane = callPackage ../applications/misc/freeplane { };
+
   freepv = callPackage ../applications/graphics/freepv { };
 
   xfontsel = callPackage ../applications/misc/xfontsel { };
@@ -17466,7 +17468,7 @@ with pkgs;
   testssl = callPackage ../applications/networking/testssl { };
 
   umurmur = callPackage ../applications/networking/umurmur { };
-  
+
   udocker = pythonPackages.callPackage ../tools/virtualization/udocker { };
 
   unigine-valley = callPackage ../applications/graphics/unigine-valley { };
