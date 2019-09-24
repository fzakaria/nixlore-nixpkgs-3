From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl-gui: init at 0.4
Date: Tue, 24 Sep 2019 09:06:46 +0000
Message-ID: <69343.patch.1039985fb114@nixpkgs.nixlore.dev>
In-Reply-To: <69343@nixpkgs.nixlore.dev>
References: <69343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69343/commits/1039985fb11480bb98bca90677abcf8ac448f8bf
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twodict/default.nix        | 18 ++++++++++
 pkgs/tools/misc/youtube-dl-gui/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  4 +++
 4 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/twodict/default.nix
 create mode 100644 pkgs/tools/misc/youtube-dl-gui/default.nix

diff --git a/pkgs/development/python-modules/twodict/default.nix b/pkgs/development/python-modules/twodict/default.nix
new file mode 100644
index 000000000000..6d297b82fac5
--- /dev/null
+++ b/pkgs/development/python-modules/twodict/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "twodict";
+  version = "1.2";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "0ifv7dv18jn2lg0a3l6zdlvmmlda2ivixfjbsda58a2ay6kxznr0";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/MrS0m30n3/twodict/wiki";
+    description = "Two way ordered dictionary";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ alexarice ];
+  };
+}
diff --git a/pkgs/tools/misc/youtube-dl-gui/default.nix b/pkgs/tools/misc/youtube-dl-gui/default.nix
new file mode 100644
index 000000000000..ac2b712ef92b
--- /dev/null
+++ b/pkgs/tools/misc/youtube-dl-gui/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchFromGitHub,
+  ffmpegSupport ? false, ffmpeg_4,
+  wxPython, gettext, twodict, youtube-dl }:
+
+buildPythonPackage rec {
+  pname = "youtube-dl-gui";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "MrS0m30n3";
+    repo = "youtube-dl-gui";
+    rev = version;
+    sha256 = "1znnjd3ks8r5bsdg9k94yjpwcynlif6l4c07lmlby8vkgpgn0hyj";
+  };
+
+  preBuild = ''
+    export HOME=$NIX_BUILD_TOP
+  '';
+
+  propagatedBuildInputs = [ wxPython twodict youtube-dl ];
+
+  nativeBuildInputs = [ gettext ];
+
+  doCheck = false; # tests rely on display
+
+  makeWrapperArgs = lib.optional ffmpegSupport ''--prefix PATH : "${lib.makeBinPath [ ffmpeg_4 ]}"'';
+
+  meta = with lib; {
+    description = "A cross platform front-end GUI of the popular youtube-dl written in wxPython";
+    homepage = "https://mrs0m30n3.github.io/youtube-dl-gui/";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ alexarice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bd09af6ac34..8621bdaf3945 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21608,6 +21608,8 @@ in
 
   youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
 
+  youtube-dl-gui = with python2Packages; toPythonApplication youtube-dl-gui;
+
   youtube-viewer = perlPackages.WWWYoutubeViewer;
 
   ytcc = callPackage ../tools/networking/ytcc { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e40a1e67378..29241bc1606a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1228,6 +1228,8 @@ in {
 
   trio = callPackage ../development/python-modules/trio {};
 
+  twodict = callPackage ../development/python-modules/twodict {};
+
   sniffio = callPackage ../development/python-modules/sniffio { };
 
   spyder-kernels = callPackage ../development/python-modules/spyder-kernels {};
@@ -5137,6 +5139,8 @@ in {
     phantomjsSupport = false;
   };
 
+  youtube-dl-gui = callPackage ../tools/misc/youtube-dl-gui {};
+
   zconfig = callPackage ../development/python-modules/zconfig { };
 
   zc_lockfile = callPackage ../development/python-modules/zc_lockfile { };
