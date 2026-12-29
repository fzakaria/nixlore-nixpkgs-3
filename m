From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf: disable test_4392 on Python 3.15
Date: Tue, 29 Dec 2026 18:49:28 +0000
Message-ID: <609060.patch.558f0010b445@nixpkgs.nixlore.dev>
In-Reply-To: <609060@nixpkgs.nixlore.dev>
References: <609060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609060/commits/558f0010b4451a8b133dabb43791d69af646fb63
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_4392 expects no warnings, but typing.ByteString is deprecated
---
 pkgs/development/python-modules/pymupdf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index f0ac072cf123..aa9b5333d539 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   python,
+  pythonAtLeast,
   toPythonModule,
 
   # build-system
@@ -163,6 +164,10 @@ buildPythonPackage (finalAttrs: {
     "test_5001"
     # Warnings text not empty
     "test_5049"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.15") [
+    # https://github.com/pymupdf/PyMuPDF/issues/5407
+    "test_4392"
   ];
 
   disabledTestPaths = [
