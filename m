From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Wed, 01 Nov 2017 07:17:27 +0000
Message-ID: <31075.patch.66c373e0d93a@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075/commits/66c373e0d93a00282af857e4e0e31f2d5818e046
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runescape-launcher/default.nix | 29 ++++++++++++++++++++++
 pkgs/games/runescape-launcher/runtime.nix | 30 +++++++++++++++++++++++
 pkgs/games/runescape-launcher/wrapper.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 4 files changed, 87 insertions(+)
 create mode 100644 pkgs/games/runescape-launcher/default.nix
 create mode 100644 pkgs/games/runescape-launcher/runtime.nix
 create mode 100644 pkgs/games/runescape-launcher/wrapper.nix

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
new file mode 100644
index 000000000000..9f8c484607bd
--- /dev/null
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, newScope }:
+
+let
+  callPackage = newScope self;
+  self = {
+    runescape-launcher-runtime = callPackage ./runtime.nix {};
+    runescape-launcher-wrapper = callPackage ./wrapper.nix {};
+  };
+in
+
+with self;
+
+stdenv.mkDerivation rec {
+  name = "runescape-launcher-${version}";
+  version = runescape-launcher-runtime.version;
+
+  buildInputs = [
+    runescape-launcher-runtime
+    runescape-launcher-wrapper
+  ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s ${runescape-launcher-wrapper}/bin/${runescape-launcher-wrapper.name} $out/bin/runescape-launcher
+    ln -s ${runescape-launcher-runtime}/share $out/share
+  '';
+}
diff --git a/pkgs/games/runescape-launcher/runtime.nix b/pkgs/games/runescape-launcher/runtime.nix
new file mode 100644
index 000000000000..5a5a9579129e
--- /dev/null
+++ b/pkgs/games/runescape-launcher/runtime.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, dpkg }:
+
+stdenv.mkDerivation rec {
+  name = "runescape-launcher-runtime-${version}";
+  version = "2.2.4";
+
+  src = fetchurl {
+    url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/runescape-launcher/runescape-launcher_${version}_amd64.deb";
+    sha256 = "0yab34widf3j4s6lhn6w1q76kihrbyphmr4ifkkawg10csd0n17l";
+  };
+
+  dontPatchELF = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ dpkg ];
+  unpackCmd = "dpkg -x $curSrc .";
+
+  installPhase = ''
+    cp -r . $out
+    substituteInPlace $out/bin/runescape-launcher --replace /usr/share $out/share
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Runescape NXT client";
+    homepage = https://www.runescape.com;
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ yegortimoshenko ];
+  };
+}
diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
new file mode 100644
index 000000000000..4153168bfd4f
--- /dev/null
+++ b/pkgs/games/runescape-launcher/wrapper.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:
+
+buildFHSUserEnv rec {
+  name = "runescape-launcher-wrapper-${runescape-launcher-runtime.version}";
+
+  runScript = "${runescape-launcher-runtime}/bin/runescape-launcher";
+
+  targetPkgs = pkgs: with pkgs // pkgs.xorg; [
+    libSM
+    libX11
+    libXxf86vm
+    libpng12
+    glib
+    glib_networking
+    pango
+    cairo
+    gdk_pixbuf
+    curl
+    gtk2
+    expat
+    SDL2
+    zlib
+    glew110
+    mesa
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a96fbe66228..e4f17232cb30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17965,6 +17965,8 @@ with pkgs;
 
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
+  runescape-launcher = callPackage ../games/runescape-launcher { };
+
   saga = callPackage ../applications/gis/saga { };
 
   samplv1 = callPackage ../applications/audio/samplv1 { };
