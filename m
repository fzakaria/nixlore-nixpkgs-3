From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quad-morph-filter: 1.0.0 -> 2.0.0
Date: Tue, 29 Dec 2026 21:03:17 +0000
Message-ID: <609114.patch.fcc345bb0024@nixpkgs.nixlore.dev>
In-Reply-To: <609114@nixpkgs.nixlore.dev>
References: <609114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609114/commits/fcc345bb0024fb16b9cd70eb43cfafec9b02a00a
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filtervisualizer-clamp-width.patch        | 38 -------------------
 pkgs/by-name/qu/quad-morph-filter/package.nix | 13 ++-----
 2 files changed, 3 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quad-morph-filter/filtervisualizer-clamp-width.patch

diff --git a/pkgs/by-name/qu/quad-morph-filter/filtervisualizer-clamp-width.patch b/pkgs/by-name/qu/quad-morph-filter/filtervisualizer-clamp-width.patch
deleted file mode 100644
index 0a223d02cb47..000000000000
--- a/pkgs/by-name/qu/quad-morph-filter/filtervisualizer-clamp-width.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/Source/UI/FilterVisualizer.cpp b/Source/UI/FilterVisualizer.cpp
-index 103da54..c96a62a 100644
---- a/Source/UI/FilterVisualizer.cpp
-+++ b/Source/UI/FilterVisualizer.cpp
-@@ -151,9 +151,15 @@ void FilterVisualizer::paint(juce::Graphics& g)
- 
-     wA = wMixArr[0]; wB = wMixArr[1]; wC = wMixArr[2]; wD = wMixArr[3];
-     // ----- 周波数応答の計算 -----
--    int wInt = (int)w;
-+    // The standalone window is resizable, and on HiDPI / large / tiled displays
-+    // the visualizer is far wider than the design's assumed ~700px. Clamp the
-+    // working width to the rawMag capacity: an unclamped px loop writes past the
-+    // end of rawMag and corrupts the adjacent editor members (the next member,
-+    // groupA.enableButton, is child #2 of the editor), which later crashes in
-+    // Component::paintComponentAndChildren via a dangling affineTransform.
-+    const int wInt = juce::jmin ((int) w, (int) rawMag.size() - 1);
-     // rawMag はメンバー変数 (paint()内allocを回避)。使用範囲だけゼロクリア。
--    std::fill(rawMag.begin(), rawMag.begin() + juce::jmin(wInt + 2, 1024), 0.0f);
-+    std::fill(rawMag.begin(), rawMag.begin() + juce::jmin(wInt + 2, (int) rawMag.size()), 0.0f);
-     for (int px = 0; px <= wInt; ++px)
-     {
-         float freq = 20.0f * std::pow(1000.0f, (float)px / w);
-diff --git a/Source/UI/FilterVisualizer.h b/Source/UI/FilterVisualizer.h
-index 05a193b..4854851 100644
---- a/Source/UI/FilterVisualizer.h
-+++ b/Source/UI/FilterVisualizer.h
-@@ -25,8 +25,9 @@ private:
-     QuadMorphFilterAudioProcessorEditor* editor = nullptr;
- 
-     // paint() 内アロケーション禁止 (CLAUDE.md §4) のためメンバーに移行。
--    // FilterVisualizer の幅は最大 ~700px なので 1024 で十分。
--    std::array<float, 1024> rawMag {};
-+    // Sized to cover wide / HiDPI windows; paint() additionally clamps the
-+    // working width to this capacity so the buffer can never be overrun.
-+    std::array<float, 4096> rawMag {};
- 
-     // Background color randomization
-     juce::Colour bgColour = juce::Colour(0xff2a2a2a);  // Default dark color
diff --git a/pkgs/by-name/qu/quad-morph-filter/package.nix b/pkgs/by-name/qu/quad-morph-filter/package.nix
index f3949e170a63..1bd244fe1ecd 100644
--- a/pkgs/by-name/qu/quad-morph-filter/package.nix
+++ b/pkgs/by-name/qu/quad-morph-filter/package.nix
@@ -22,26 +22,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quad-morph-filter";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "OTODESK4193";
     repo = "QuadMorphFilter";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-xz97h8j411r7g6fSVDo8E4ARLyIP++qK26aTvDqP+Yo=";
+    hash = "sha256-OzuHCT0P/fKnTuHDqT4GQMPh9Fo70Yc5BCrcGCNAImA=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  # FilterVisualizer writes a per-pixel response curve into a fixed
-  # std::array<float,1024>, assuming the editor is <=1024px wide. The standalone
-  # window is resizable (HiDPI/large/tiled displays make it far wider), so the
-  # write overruns the array and smashes adjacent editor members -> SIGSEGV on the
-  # first paint. Clamp the width to the buffer and size the buffer for wide windows.
-  # see https://github.com/OTODESK4193/QuadMorphFilter/issues/2
-  patches = [ ./filtervisualizer-clamp-width.patch ];
-
   postPatch = ''
     # Use JUCE from nixpkgs instead of a hardcoded Windows path, and drop
     # -mavx2/-mfma: baseline x86_64-linux has no AVX2 and other platforms
@@ -78,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream pulls xsimd via FetchContent; resolve it through
     # find_package against the xsimd in buildInputs instead of the network.
     (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+    (lib.cmakeBool "QUADMORPH_BUILD_TESTS" false)
   ];
 
   cmakeBuildType = "RelWithDebInfo";
