From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.osxphotos: patch for CVE-2026-151931
Date: Sat, 19 Dec 2026 00:21:52 +0000
Message-ID: <604459.patch.37b240de0126@nixpkgs.nixlore.dev>
In-Reply-To: <604459@nixpkgs.nixlore.dev>
References: <604459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604459/commits/37b240de012616f0bd121625bbb1b23c191e13a9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219002152.zXyu8gTmbrVebjwee937DgwDxr2AG2D1qm6HRP6yh7U@z>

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
