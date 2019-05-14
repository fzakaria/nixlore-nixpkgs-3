From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vapoursynthPlugins.beziercurve: init at r2
Date: Tue, 14 May 2019 23:19:59 +0000
Message-ID: <61524.patch.0318cbf6ace3@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/0318cbf6ace34403dfd9cecd57992aa8501c0809
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/beziercurve/default.nix           | 43 +++++++++++++++++++
 .../libraries/vapoursynth/plugins/default.nix |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/beziercurve/default.nix

diff --git a/pkgs/development/libraries/vapoursynth/plugins/beziercurve/default.nix b/pkgs/development/libraries/vapoursynth/plugins/beziercurve/default.nix
new file mode 100644
index 000000000000..f82f53daf397
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/beziercurve/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, vapoursynth }:
+
+let
+  ext = stdenv.targetPlatform.extensions.sharedLibrary;
+in stdenv.mkDerivation rec {
+  pname = "vapoursynth-beziercurve";
+  version = "r2";
+
+  src = fetchFromGitHub {
+    owner = "kewenyu";
+    repo = "VapourSynth-BezierCurve";
+    rev = version;
+    sha256 = "0c96gqa3f2wrm2d22q9qwqq3mk8jir7dl4chxqb2kpcjv4wh3xjg";
+  };
+
+  buildInputs = [ vapoursynth ];
+
+  patchPhase = ''
+    substituteInPlace VapourSynth-BezierCurve/BezierCurve.h \
+        --replace '<vapoursynth\' '<vapoursynth/'
+  '';
+
+  buildPhase = ''
+    c++ -fPIC -shared -I${vapoursynth.dev}/include/vapoursynth \
+        -o VapourSynth-BezierCurve${ext} \
+	      VapourSynth-BezierCurve/BezierCurve.cpp \
+        VapourSynth-BezierCurve/CubicBezierCurve.cpp \
+        VapourSynth-BezierCurve/QuadraticBezierCurve.cpp \
+        VapourSynth-BezierCurve/VapourSynth-BezierCurve.cpp
+  '';
+
+  installPhase = ''
+    install -D VapourSynth-BezierCurve${ext} $out/lib/vapoursynth/VapourSynth-BezierCurve${ext}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A bézier curve plugin for VapourSynth";
+    homepage = https://github.com/kewenyu/VapourSynth-BezierCurve;
+    license = licenses.mit;
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index 3ecf16e7ba04..95787eb4f69a 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -3,6 +3,8 @@
 {
   autocrop = pkgs.callPackage ./autocrop { };
 
+  beziercurve = pkgs.callPackage ./beziercurve { };
+
   # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
   ffms2 = pkgs.ffms;
 
