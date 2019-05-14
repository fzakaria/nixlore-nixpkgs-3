From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] vapoursynthPlugins.bilateral: init at r3
Date: Tue, 14 May 2019 23:20:01 +0000
Message-ID: <61524.patch.c47afff01e1b@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/c47afff01e1bd939b7e65f2e524ce0e948c53b33
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/plugins/bilateral/default.nix | 28 +++++++++++++++++++
 .../libraries/vapoursynth/plugins/default.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/bilateral/default.nix

diff --git a/pkgs/development/libraries/vapoursynth/plugins/bilateral/default.nix b/pkgs/development/libraries/vapoursynth/plugins/bilateral/default.nix
new file mode 100644
index 000000000000..dbf48485d77c
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/bilateral/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, which, vapoursynth }:
+
+stdenv.mkDerivation rec {
+  pname = "vapoursynth-bilateral";
+  version = "r3";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfVapourSynthEvolution";
+    repo = "VapourSynth-Bilateral";
+    rev = version;
+    sha256 = "05rhbg84z74rk3jcxa6abgqcqnjzgmjw03wljxa55jc358h9a6f0";
+  };
+
+  preConfigure = "chmod +x configure";
+  dontAddPrefix = true;
+  configureFlags = [ "--install=$(out)/lib/vapoursynth" ];
+
+  nativeBuildInputs = [ which ];
+  buildInputs = [ vapoursynth ];
+
+  meta = with stdenv.lib; {
+    description = "Bilateral filter for VapourSynth";
+    homepage = https://github.com/HomeOfVapourSynthEvolution/VapourSynth-Bilateral;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index fff48b6ea81f..4a735d8c1513 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -7,6 +7,8 @@
 
   bifrost = pkgs.callPackage ./bifrost { };
 
+  bilateral = pkgs.callPackage ./bilateral { };
+
   # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
   ffms2 = pkgs.ffms;
 
