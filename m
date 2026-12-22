From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.loopy: fix compatibility with islpy 2026.2
Date: Tue, 22 Dec 2026 14:24:12 +0000
Message-ID: <605994.patch.36306a104a22@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/36306a104a22bea4670ed5eea13f919848f8406b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/inducer/loopy/commit/ff5e2e20277c4cc1bbe3f4e8dfb8fe7fac0750a7
Link: https://github.com/firedrakeproject/firedrake/pull/5378
Assisted-by: Antigravity (Gemini)
---
 .../python-modules/loopy/default.nix           | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
index e8b93f150d03..49a7c814091a 100644
--- a/pkgs/development/python-modules/loopy/default.nix
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   writableTmpDirAsHomeHook,
 
   # build-system
@@ -40,6 +41,23 @@ buildPythonPackage (finalAttrs: {
     fetchSubmodules = true; # submodule at `loopy/target/c/compyte`
   };
 
+  patches = [
+    # Fix compatibility with islpy >= 2026.2 (dropped implicit BasicSet -> Set downcasts)
+    (fetchpatch2 {
+      url = "https://github.com/inducer/loopy/commit/ff5e2e20277c4cc1bbe3f4e8dfb8fe7fac0750a7.patch?full_index=1";
+      excludes = [ "loopy/transform/iname.py" ];
+      hash = "sha256-38xcB7s5H01XBl0fUi69Gl+wDNbe5bdjm4kUNzQNtvw=";
+    })
+  ];
+
+  # Apply the remaining hunk from ff5e2e20277c4cc1bbe3f4e8dfb8fe7fac0750a7 to v2025.2
+  postPatch = ''
+    substituteInPlace loopy/transform/iname.py \
+      --replace-fail "aff_split_iname.lt_set(aligned_size)" "aff_split_iname.to_pw_aff().lt_set(aligned_size)" \
+      --replace-fail "box_dom <= dom" "box_dom <= dom.to_set()" \
+      --replace-fail "dom <= box_dom" "dom.to_set() <= box_dom"
+  '';
+
   build-system = [ hatchling ];
 
   nativeBuildInputs = [ writableTmpDirAsHomeHook ];
