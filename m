From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchcodec: fix tests with FFmpeg 9.1
Date: Tue, 15 Dec 2026 00:45:46 +0000
Message-ID: <602589.patch.1836f39cbd7d@nixpkgs.nixlore.dev>
In-Reply-To: <602589@nixpkgs.nixlore.dev>
References: <602589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602589/commits/1836f39cbd7d0e9580e0db9cd4b420d05709ef9b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
