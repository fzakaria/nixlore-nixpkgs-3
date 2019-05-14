From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vapoursynthPlugins.autocrop: init at 0.1
Date: Tue, 14 May 2019 23:19:58 +0000
Message-ID: <61524.patch.56d17ddd90b0@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/56d17ddd90b0db67c24e233f6574bb11e8e588d3
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/plugins/autocrop/default.nix  | 35 +++++++++++++++++++
 .../libraries/vapoursynth/plugins/default.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/autocrop/default.nix

diff --git a/pkgs/development/libraries/vapoursynth/plugins/autocrop/default.nix b/pkgs/development/libraries/vapoursynth/plugins/autocrop/default.nix
new file mode 100644
index 000000000000..4a5e90b0ca3d
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/autocrop/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, pkg-config, vapoursynth }:
+
+let
+  ext = stdenv.targetPlatform.extensions.sharedLibrary;
+in stdenv.mkDerivation rec {
+  pname = "vapoursynth-autocrop";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "Irrational-Encoding-Wizardry";
+    repo = pname;
+    rev = version;
+    sha256 = "15ph5w78d0p56n6x5ys24a1n0xs1bd1fbc783349px1l8606h1ac";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ vapoursynth ];
+
+  buildPhase = ''
+    c++ -std=c++11 -shared -fPIC -O2 -I${vapoursynth.dev}/include/vapoursynth \
+        autocrop.cpp -o libautocrop${ext}
+  '';
+
+  installPhase = ''
+    install -D libautocrop${ext} $out/lib/vapoursynth/libautocrop${ext}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Autocrop for VapourSynth";
+    homepage = https://github.com/Irrational-Encoding-Wizardry/vapoursynth-autocrop;
+    license = licenses.unfree; # no license
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index 405a98e59f94..3ecf16e7ba04 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -1,6 +1,8 @@
 { pkgs }:
 
 {
+  autocrop = pkgs.callPackage ./autocrop { };
+
   # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
   ffms2 = pkgs.ffms;
 
