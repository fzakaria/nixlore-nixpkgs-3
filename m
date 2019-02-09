From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] kalibrate-hackrf: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:39 +0000
Message-ID: <55483.patch.8a17826eed56@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/8a17826eed56aa1e19e867e382dc105ee238fe65
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/kalibrate-hackrf/default.nix        | 37 +++++++++++++++++++
 pkgs/tools/misc/kalibrate-hackrf/default.nix  | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/radio/kalibrate-hackrf/default.nix
 delete mode 100644 pkgs/tools/misc/kalibrate-hackrf/default.nix

diff --git a/pkgs/applications/radio/kalibrate-hackrf/default.nix b/pkgs/applications/radio/kalibrate-hackrf/default.nix
new file mode 100644
index 000000000000..0bd6f573ead0
--- /dev/null
+++ b/pkgs/applications/radio/kalibrate-hackrf/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, fftw, hackrf, libusb1 }:
+
+stdenv.mkDerivation rec {
+  name = "kalibrate-hackrf-unstable-20160827";
+
+  # There are no tags/releases, so use the latest commit from git master.
+  # Currently, the latest commit is from 2016-07-03.
+  src = fetchFromGitHub {
+    owner = "scateu";
+    repo = "kalibrate-hackrf";
+    rev = "2492c20822ca6a49dce97967caf394b1d4b2c43e";
+    sha256 = "1jvn1qx7csgycxpx1k804sm9gk5a0c65z9gh8ybp9awq3pziv0nx";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+
+  buildInputs = [ fftw hackrf libusb1 ];
+
+  postInstall = ''
+    mv $out/bin/kal $out/bin/kal-hackrf
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Calculate local oscillator frequency offset in hackrf devices";
+    longDescription = ''
+      Kalibrate, or kal, can scan for GSM base stations in a given frequency
+      band and can use those GSM base stations to calculate the local
+      oscillator frequency offset.
+
+      This package is for hackrf devices.
+    '';
+    homepage = https://github.com/scateu/kalibrate-hackrf;
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mog ];
+  };
+}
diff --git a/pkgs/tools/misc/kalibrate-hackrf/default.nix b/pkgs/tools/misc/kalibrate-hackrf/default.nix
deleted file mode 100644
index 0bd6f573ead0..000000000000
--- a/pkgs/tools/misc/kalibrate-hackrf/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, fftw, hackrf, libusb1 }:
-
-stdenv.mkDerivation rec {
-  name = "kalibrate-hackrf-unstable-20160827";
-
-  # There are no tags/releases, so use the latest commit from git master.
-  # Currently, the latest commit is from 2016-07-03.
-  src = fetchFromGitHub {
-    owner = "scateu";
-    repo = "kalibrate-hackrf";
-    rev = "2492c20822ca6a49dce97967caf394b1d4b2c43e";
-    sha256 = "1jvn1qx7csgycxpx1k804sm9gk5a0c65z9gh8ybp9awq3pziv0nx";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
-
-  buildInputs = [ fftw hackrf libusb1 ];
-
-  postInstall = ''
-    mv $out/bin/kal $out/bin/kal-hackrf
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Calculate local oscillator frequency offset in hackrf devices";
-    longDescription = ''
-      Kalibrate, or kal, can scan for GSM base stations in a given frequency
-      band and can use those GSM base stations to calculate the local
-      oscillator frequency offset.
-
-      This package is for hackrf devices.
-    '';
-    homepage = https://github.com/scateu/kalibrate-hackrf;
-    license = licenses.bsd2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.mog ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edfa7c1047af..34a70191e9b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3587,7 +3587,7 @@ in
 
   kalibrate-rtl = callPackage ../tools/misc/kalibrate-rtl { };
 
-  kalibrate-hackrf = callPackage ../tools/misc/kalibrate-hackrf { };
+  kalibrate-hackrf = callPackage ../applications/radio/kalibrate-hackrf { };
 
   kakoune = callPackage ../applications/editors/kakoune { };
 
