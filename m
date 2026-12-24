From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.osxphotos: patch for CVE-2026-151931
Date: Thu, 24 Dec 2026 09:41:18 +0000
Message-ID: <606832.patch.30bc4a63c473@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/30bc4a63c4737ebf752a105677f453fefd4c28dc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37b240de012616f0bd121625bbb1b23c191e13a9)
---
 pkgs/development/python-modules/osxphotos/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index ec87c02b4d62..ca527f55ca11 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-
+  fetchpatch2,
   beautifulsoup4,
   bitmath,
   bpylist2,
@@ -53,6 +53,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nqNM5Y1+PTFybs2aouLW8UnI9BWbbZU0kD2Whfel7ng=";
   };
 
+  patches = [
+    # https://github.com/RhetTbull/osxphotos/issues/2339
+    (fetchpatch2 {
+      name = "CVE-2026-151931.patch";
+      url = "https://github.com/RhetTbull/osxphotos/commit/a26af51168f7fb4c9eba50aeff7673182556536f.patch?full_index=1";
+      hash = "sha256-dW14Xd1ASzxsO7r+W3nwMEfRRbKW4Y0dfTA1zK+GobA=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "bitmath"
     "mako"
