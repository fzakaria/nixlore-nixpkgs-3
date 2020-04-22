From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dosbox-staging: init at v0.75.0-rc1
Date: Wed, 22 Apr 2020 02:37:54 +0000
Message-ID: <85744.patch.e01bfe526692@nixpkgs.nixlore.dev>
In-Reply-To: <85744@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744/commits/e01bfe52669263ffa24b7c41cbdd36380a3d9d9b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/emulators/dosbox-staging/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/misc/emulators/dosbox-staging/default.nix

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
new file mode 100644
index 000000000000..1e238012e033
--- /dev/null
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchFromGitHub, autoconf, autoconf-archive, automake, pkgconfig, alsaLib, SDL2, SDL2_net, libGL, libGLU, libogg, opusfile }:
+
+stdenv.mkDerivation rec {
+  pname = "dosbox-staging";
+  version = "v0.75.0-rc1";
+
+  src = fetchFromGitHub {
+    owner = "dreamer";
+    repo = pname;
+    rev = version;
+    sha256 = "0yr4ifpwk49cgy60y56hkpsyx89f8n45yqq5a9f8rvyq56m1nr1x";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ autoconf autoconf-archive automake SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
+
+  preConfigure = "./autogen.sh";
+
+  preBuild = ''
+    buildFlagsArray=( "CXXFLAGS=-O3 -DNDEBUG" )
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    cp $src/contrib/linux/dosbox-staging.desktop $out/share/applications/dosbox-staging.desktop
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp $src/contrib/icons/dosbox-staging.svg $out/share/icons/hicolor/scalable/apps/dosbox-staging.svg
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A modernized DOS emulator";
+    homepage = "https://github.com/dreamer/dosbox-staging";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ joshuafern ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index febca8418674..9b4a4b728187 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25227,6 +25227,8 @@ in
 
   dosbox = callPackage ../misc/emulators/dosbox { };
 
+  dosbox-staging = callPackage ../misc/emulators/dosbox-staging { };
+
   dpkg = callPackage ../tools/package-management/dpkg { };
 
   dumb = callPackage ../misc/dumb { };
