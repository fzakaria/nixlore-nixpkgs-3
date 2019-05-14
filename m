From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vapoursynthPlugins.bm3d: init at r8
Date: Tue, 14 May 2019 23:20:02 +0000
Message-ID: <61524.patch.d5871fa96a46@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/d5871fa96a4697c586b3216f77ef02616fded386
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/plugins/bm3d/default.nix      | 33 +++++++++++++++++++
 .../libraries/vapoursynth/plugins/default.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/bm3d/default.nix

diff --git a/pkgs/development/libraries/vapoursynth/plugins/bm3d/default.nix b/pkgs/development/libraries/vapoursynth/plugins/bm3d/default.nix
new file mode 100644
index 000000000000..248e311e4b19
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/bm3d/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkg-config, vapoursynth, fftwSinglePrec }:
+
+stdenv.mkDerivation rec {
+  pname = "vapoursynth-bm3d";
+  version = "r8";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfVapourSynthEvolution";
+    repo = "VapourSynth-BM3D";
+    rev = version;
+    sha256 = "0hifiyqr0vp3rkqrjbz2fvka7s8xvcpl58rjf0rvljs64bxia4v7";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [ vapoursynth fftwSinglePrec ];
+
+  # i could not find a way to override the default meson install dir.
+  # patching the file didn't work
+  installPhase =
+    let
+      ext = stdenv.targetPlatform.extensions.sharedLibrary;
+    in ''
+      install -D libbm3d${ext} $out/lib/vapoursynth/libbm3d${ext}
+    '';
+
+  meta = with stdenv.lib; {
+    description = "BM3D denoising filter for VapourSynth";
+    homepage = https://github.com/HomeOfVapourSynthEvolution/VapourSynth-BM3D;
+    license = licenses.mit;
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
index 4a735d8c1513..2fd027540f8e 100644
--- a/pkgs/development/libraries/vapoursynth/plugins/default.nix
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -9,6 +9,8 @@
 
   bilateral = pkgs.callPackage ./bilateral { };
 
+  bm3d = pkgs.callPackage ./bm3d { };
+
   # why ffms2? it's the real name of the library and how it's referred to in vapoursynth
   ffms2 = pkgs.ffms;
 
