From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imageio: backport patch for tests with new pyav
Date: Sat, 19 Dec 2026 19:39:17 +0000
Message-ID: <604769.patch.c0e3d093254e@nixpkgs.nixlore.dev>
In-Reply-To: <604769@nixpkgs.nixlore.dev>
References: <604769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604769/commits/c0e3d093254e3649b1f943134e31acffc560fd1b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes to pyav added a new type that is not recognized by the test in
imageio. backport the patch which added this to the relevant allowlist.
not fetchpatched as it was sqaush-merged as part of an involved pr and
we do not want the rest of the more-involved changes.

https://hydra.nixos.org/build/357872014/step/1/log
---
 .../allow-pyav-cuarray-in-dtype-test.patch    | 28 +++++++++++++++++++
 .../python-modules/imageio/default.nix        |  3 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/imageio/allow-pyav-cuarray-in-dtype-test.patch

diff --git a/pkgs/development/python-modules/imageio/allow-pyav-cuarray-in-dtype-test.patch b/pkgs/development/python-modules/imageio/allow-pyav-cuarray-in-dtype-test.patch
new file mode 100644
index 000000000000..7824bc936124
--- /dev/null
+++ b/pkgs/development/python-modules/imageio/allow-pyav-cuarray-in-dtype-test.patch
@@ -0,0 +1,28 @@
+From 7af1fe21530629313b9b52ab46498fcbb8ff54c3 Mon Sep 17 00:00:00 2001
+From: Cursor Agent <cursoragent@cursor.com>
+Date: Sat, 12 Dec 2026 18:58:12 +0000
+Subject: [PATCH] TEST: allowlist PyAV cuarray in video format dtype test
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+PyAV 19.1.0 exposes the no-component hw format cuarray, which breaks
+test_video_format_to_dtype the same way as other fake formats.
+
+Co-authored-by: Sebastian Wallkötter <sebastian@wallkoetter.net>
+---
+ tests/test_pyav.py | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tests/test_pyav.py b/tests/test_pyav.py
+index c0ae3bde1..a1e9a5435 100644
+--- a/tests/test_pyav.py
++++ b/tests/test_pyav.py
+@@ -134,6 +134,7 @@ def test_video_format_to_dtype():
+     # from these so we have to raise instead.
+     fake_formats = [
+         "amf",
++        "cuarray",
+         "cuda",
+         "d3d11",
+         "d3d11va_vld",
diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index f7d3d04e344c..b600903eb5ab 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage rec {
     hash = "sha256-IFcLIEcUpWeCyTKnPCCd1poIzQsIRQ/IcrShYhoxi6w=";
   };
 
+  # vendored commit from merged pr: https://github.com/imageio/imageio/pull/1114
+  patches = [ ./allow-pyav-cuarray-in-dtype-test.patch ];
+
   postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace tests/test_core.py \
       --replace-fail 'ctypes.util.find_library("GL")' '"${libgl}"'
