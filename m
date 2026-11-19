From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] python315Packages.pymupdf: disable test_4392
Date: Thu, 19 Nov 2026 16:45:22 +0000
Message-ID: <590520.patch.788ee6534749@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/788ee653474910da82e219b60476e29c4072c673
X-GitHub-Login: hatch01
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
