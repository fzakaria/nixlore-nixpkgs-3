From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.libav: backport patch fixing test with ffmpeg 9.1
Date: Sat, 12 Dec 2026 15:20:04 +0000
Message-ID: <601400.patch.2d292461f4d8@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2d292461f4d81478915fc0e16211c39a21162a15
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152004.Xm3k8d3tjt-mpcHm0Blm1jVtOJtpodKW2hp3wpktRd0@z>

I am not touching the Nim rewrite, sorry.
---
 pkgs/development/python-modules/av/default.nix  |  5 +++++
 .../python-modules/av/ffmpeg-9.1.patch          | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/av/ffmpeg-9.1.patch

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 0d96defe46d7..29ce689fc714 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vCrlozqBMevKIszzH9bngyL2i810YJBPrO40kd0Q/vA=";
   };
 
+  patches = [
+    # manual backport of https://github.com/PyAV-Org/PyAV/commit/cb3a3cf4bfe6beb3f2045b0da98262d83db34148
+    ./ffmpeg-9.1.patch
+  ];
+
   build-system = [
     cython
     setuptools
diff --git a/pkgs/development/python-modules/av/ffmpeg-9.1.patch b/pkgs/development/python-modules/av/ffmpeg-9.1.patch
new file mode 100644
index 000000000000..ad4580d7edde
--- /dev/null
+++ b/pkgs/development/python-modules/av/ffmpeg-9.1.patch
@@ -0,0 +1,17 @@
+diff --git a/tests/test_codec_context.py b/tests/test_codec_context.py
+index c964ce9a..3662c4c6 100644
+--- a/tests/test_codec_context.py
++++ b/tests/test_codec_context.py
+@@ -128,7 +128,11 @@ class TestCodecContext(TestCase):
+ 
+     def test_codec_delay(self) -> None:
+         with av.open(fate_suite("mkv/codec_delay_opus.mkv")) as container:
+-            assert container.streams.audio[0].codec_context.delay == 312
++            cctx = container.streams.audio[0].codec_context
++            assert cctx.initial_padding == 312
++            # Since FFmpeg 9.1 the decoder sets delay itself when opened.
++            cctx.open()
++            assert cctx.delay == 312
+         with av.open(fate_suite("h264/interlaced_crop.mp4")) as container:
+             assert container.streams.video[0].codec_context.delay == 0
+ 
