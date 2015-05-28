From: "Allen Nelson" <ithinkican@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix undefined variable
Date: Thu, 28 May 2015 18:56:22 +0000
Message-ID: <8045.patch.18bb7a40478c@nixpkgs.nixlore.dev>
In-Reply-To: <8045@nixpkgs.nixlore.dev>
References: <8045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8045/commits/18bb7a40478c883c539d7e268cf93fe0902899db
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix                    | 4 ++--
 pkgs/top-level/python-support/numpy-scipy-support.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38636840b9ba..bf5ee48579f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7805,7 +7805,7 @@ let
   numpy = let
     support = import ./python-support/numpy-scipy-support.nix {
       inherit python;
-      atlas = atlasWithLapack;
+      atlas = pkgs.atlasWithLapack;
       pkgName = "numpy";
     };
   in buildPythonPackage ( rec {
@@ -11183,7 +11183,7 @@ let
   scipy = let
     support = import ./python-support/numpy-scipy-support.nix {
       inherit python;
-      atlas = atlasWithLapack;
+      atlas = pkgs.atlasWithLapack;
       pkgName = "numpy";
     };
   in buildPythonPackage rec {
diff --git a/pkgs/top-level/python-support/numpy-scipy-support.nix b/pkgs/top-level/python-support/numpy-scipy-support.nix
index d991a98925a7..6cca704dcdae 100644
--- a/pkgs/top-level/python-support/numpy-scipy-support.nix
+++ b/pkgs/top-level/python-support/numpy-scipy-support.nix
@@ -16,7 +16,7 @@
 
     _python=${python}/bin/${python.executable}
 
-    # We will "install" into a temp directory, so that we can run the numpy
+    # We will "install" into a temp directory, so that we can run the
     # tests (see below).
     install_dir="$TMPDIR/test_install"
     install_lib="$install_dir/lib/${python.libPrefix}/site-packages"
