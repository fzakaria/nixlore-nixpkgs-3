From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.torchcodec: fix tests with FFmpeg 9.1
Date: Sat, 12 Dec 2026 15:19:59 +0000
Message-ID: <601400.patch.aa901a514b49@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/aa901a514b4912e6ab00efda126245cdae67bde5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151959.eW_SWR4qa5FZ5gO9qZMCLLs6XSxcvMdaYOtc0i5b3Bo@z>

---
 pkgs/development/python-modules/torchcodec/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index d1f343f23c5f..c689674f2f20 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   symlinkJoin,
 
   # nativeBuildInputs
@@ -58,6 +59,15 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-CCJrx8DguVCKGHBkAb7Q0B4jm7IBBNB5puFGKcrOtAk=";
   };
 
+  patches = [
+    # https://github.com/meta-pytorch/torchcodec/pull/1889
+    (fetchpatch {
+      name = "fix-tests-for-ffmpeg-9.1.patch";
+      url = "https://github.com/meta-pytorch/torchcodec/commit/b9e7bfe769a3ff6f55a86194de5f491c7ae67b66.patch";
+      hash = "sha256-uyt5mYY6K+op8QAKL+RQlzi32DOjhQNAqA7sJmvnjsQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace \
       test/utils.py \
