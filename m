From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.imageio-ffmpeg: 0.3.0 -> 0.4.1
Date: Fri, 10 May 2019 21:21:49 +0000
Message-ID: <61253.patch.c2fb88c4848d@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/c2fb88c4848d326667c07d242126a0ea15da56a9
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imageio-ffmpeg/default.nix | 61 ++++++++++++++++---
 1 file changed, 54 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
index e3a6e3bfd8db..3ba3939fc4fe 100644
--- a/pkgs/development/python-modules/imageio-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
@@ -1,22 +1,69 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, fetchurl
 , isPy3k
+, numpy
+, ffmpeg
+, pytest
+, psutil
 }:
 
 buildPythonPackage rec {
   pname = "imageio-ffmpeg";
-  version = "0.3.0";
+  version = "0.4.1";
 
-  src = fetchPypi {
-    sha256 = "1hnn00xz9jyksnx1g0r1icv6ynbdnxq4cfnmb58ikg6ymi20al18";
-    inherit pname version;
+  # pypi does not contain tests, using github sources instead
+  src = fetchFromGitHub {
+    owner = "imageio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0yv47kn0ng58638dkl75ih6dfba6bsl5kh49n7m8pg35063pwcbx";
   };
 
+  test_url1 = fetchurl {
+    url = "https://raw.githubusercontent.com/imageio/imageio-binaries/master/images/cockatoo.mp4";
+    sha256 = "19cayf0dxw7xmqzjf7q2sdh4ajxni8c2ip6j2vi8djl8lbskbpjz";
+  };
+
+  test_url2 = fetchurl {
+    url = "https://raw.githubusercontent.com/imageio/imageio-binaries/master/images/realshort.mp4";
+    sha256 = "067ygc924iv8d5bm9w1y9317n0mcd2px8ahpl6g3ni9h44n5rcx8";
+  };
+
+  buildInputs = [
+    ffmpeg
+  ];
+
   disabled = !isPy3k;
 
-  # No test infrastructure in repository.
-  doCheck = false;
+  patchPhase = ''
+    substituteInPlace imageio_ffmpeg/_utils.py  --replace \
+      'os.getenv("IMAGEIO_FFMPEG_EXE", None)' \
+      '"${ffmpeg}/bin/ffmpeg"'
+    substituteInPlace tests/testutils.py  --replace \
+      'os.path.join(test_dir, "cockatoo.mp4")' \
+      '"${test_url1}"'
+    substituteInPlace tests/testutils.py  --replace \
+      'os.path.join(test_dir, "realshort.mp4")' \
+      '"${test_url1}"'
+    substituteInPlace tests/testutils.py  --replace \
+      'os.path.join(test_dir, "test.mp4")' \
+      '"test.mp4"'
+    substituteInPlace tests/testutils.py  --replace \
+      'have_downloaded = False' \
+      'have_downloaded = True'
+  '';
+
+  checkPhase = ''
+    for f in tests/test*.py; do echo ========== $f ==========; python $f; done
+  '';
+
+  checkInputs = [
+    numpy
+    pytest
+    psutil
+  ];
 
   meta = with lib; {
     description = "FFMPEG wrapper for Python";
