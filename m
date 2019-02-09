From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] dmrconfig: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:07 +0000
Message-ID: <55483.patch.65d19fb3e55a@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/65d19fb3e55ad9fa99c438b158e316788bdaf82b
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmrconfig/default.nix  | 42 -------------------
 pkgs/applications/radio/dmrconfig/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 43 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/dmrconfig/default.nix
 create mode 100644 pkgs/applications/radio/dmrconfig/default.nix

diff --git a/pkgs/applications/misc/dmrconfig/default.nix b/pkgs/applications/misc/dmrconfig/default.nix
deleted file mode 100644
index 7125e37f7f95..000000000000
--- a/pkgs/applications/misc/dmrconfig/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, fetchFromGitHub
-, libusb1, systemd }:
-
-stdenv.mkDerivation rec {
-  name = "dmrconfig-${version}";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "sergev";
-    repo = "dmrconfig";
-    rev = version;
-    sha256 = "1qwix75z749628w583fwp7m7kxbj0k3g159sxb7vgqxbadqqz1ab";
-  };
-
-  buildInputs = [
-    libusb1 systemd
-  ];
-
-  preConfigure = ''
-    substituteInPlace Makefile \
-      --replace /usr/local/bin/dmrconfig $out/bin/dmrconfig
-  '';
-
-  makeFlags = "VERSION=${version} GITCOUNT=0";
-
-  installPhase = ''
-    mkdir -p $out/bin $out/lib/udev/rules.d
-    make install
-    install 99-dmr.rules $out/lib/udev/rules.d/99-dmr.rules
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Configuration utility for DMR radios";
-    longDescription = ''
-      DMRconfig is a utility for programming digital radios via USB programming cable.
-    '';
-    homepage = https://github.com/sergev/dmrconfig;
-    license = licenses.asl20;
-    maintainers = [ maintainers.etu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/dmrconfig/default.nix b/pkgs/applications/radio/dmrconfig/default.nix
new file mode 100644
index 000000000000..7125e37f7f95
--- /dev/null
+++ b/pkgs/applications/radio/dmrconfig/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub
+, libusb1, systemd }:
+
+stdenv.mkDerivation rec {
+  name = "dmrconfig-${version}";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "sergev";
+    repo = "dmrconfig";
+    rev = version;
+    sha256 = "1qwix75z749628w583fwp7m7kxbj0k3g159sxb7vgqxbadqqz1ab";
+  };
+
+  buildInputs = [
+    libusb1 systemd
+  ];
+
+  preConfigure = ''
+    substituteInPlace Makefile \
+      --replace /usr/local/bin/dmrconfig $out/bin/dmrconfig
+  '';
+
+  makeFlags = "VERSION=${version} GITCOUNT=0";
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib/udev/rules.d
+    make install
+    install 99-dmr.rules $out/lib/udev/rules.d/99-dmr.rules
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Configuration utility for DMR radios";
+    longDescription = ''
+      DMRconfig is a utility for programming digital radios via USB programming cable.
+    '';
+    homepage = https://github.com/sergev/dmrconfig;
+    license = licenses.asl20;
+    maintainers = [ maintainers.etu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0513ce3b292..f207bbb8d819 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16588,7 +16588,7 @@ in
     inherit (python3Packages) buildPythonApplication requests;
   };
 
-  dmrconfig = callPackage ../applications/misc/dmrconfig { };
+  dmrconfig = callPackage ../applications/radio/dmrconfig { };
 
   dmtx-utils = callPackage (callPackage ../tools/graphics/dmtx-utils) {
   };
