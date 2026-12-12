From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.torchcodec: relax test requirements even more
Date: Sat, 12 Dec 2026 15:20:01 +0000
Message-ID: <601400.patch.d4409abd878f@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d4409abd878f0c56666addc5b5c1efdc3ea75eb4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152001.jzpFzHrt9hM42ljmcLP_65_526AImdFYVPepY72vGEY@z>

---
 .../development/python-modules/torchcodec/default.nix |  2 ++
 .../python-modules/torchcodec/relax-tests.patch       | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchcodec/relax-tests.patch

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index c689674f2f20..89d336ea13e6 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -66,6 +66,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       url = "https://github.com/meta-pytorch/torchcodec/commit/b9e7bfe769a3ff6f55a86194de5f491c7ae67b66.patch";
       hash = "sha256-uyt5mYY6K+op8QAKL+RQlzi32DOjhQNAqA7sJmvnjsQ=";
     })
+    # relax test requirements even more
+    ./relax-tests.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/torchcodec/relax-tests.patch b/pkgs/development/python-modules/torchcodec/relax-tests.patch
new file mode 100644
index 000000000000..f69f842db983
--- /dev/null
+++ b/pkgs/development/python-modules/torchcodec/relax-tests.patch
@@ -0,0 +1,11 @@
+--- a/test/test_encoders.py
++++ b/test/test_encoders.py
+@@ -1028,7 +1028,7 @@ def test_video_against_ffmpeg_cli(
+         )
+ 
+         # MPEG codec used for avi format does not accept CRF
+-        percentage = 91 if format == "avi" else 99
++        percentage = 90 if format == "avi" else 99
+ 
+         assert ffmpeg_frames.shape[0] == encoder_frames.shape[0]
+         # Check that PSNR between both encoded versions is high
