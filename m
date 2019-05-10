From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.imageio: patch tests for imageio-ffmpeg version bump
Date: Fri, 10 May 2019 21:21:50 +0000
Message-ID: <61253.patch.34aeb26f787c@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/34aeb26f787c508a6618c6d8d9bdf89163033841
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imageio/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index ebb7f86f5afb..03d74e8a3ca6 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -5,7 +5,7 @@
 , pillow
 , psutil
 , imageio-ffmpeg
-, pytest
+, pytestCheckHook
 , numpy
 , isPy3k
 , ffmpeg_3
@@ -22,22 +22,31 @@ buildPythonPackage rec {
     inherit pname version;
   };
 
-  checkInputs = [ pytest psutil ] ++ stdenv.lib.optionals isPy3k [
+  checkInputs = [
+    psutil
+    pytestCheckHook
+  ] ++ stdenv.lib.optionals isPy3k [
     imageio-ffmpeg ffmpeg_3
-    ];
+  ];
+
   propagatedBuildInputs = [ numpy pillow ] ++ stdenv.lib.optionals (!isPy3k) [
     futures
     enum34
     pathlib
   ];
 
-  checkPhase = ''
+  dontUseSetuptoolsCheck = true;
+
+  preCheck = ''
     export IMAGEIO_USERDIR="$TMP"
     export IMAGEIO_NO_INTERNET="true"
     export HOME="$(mktemp -d)"
-    py.test
   '';
 
+  disabledTests = [
+    "test_get_exe_env"
+  ];
+
   # For some reason, importing imageio also imports xml on Nix, see
   # https://github.com/imageio/imageio/issues/395
 
