From: "Victor Engmark" <victor.engmark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.vcard: init at 0.13.0
Date: Mon, 23 Sep 2019 10:44:41 +0000
Message-ID: <69288.patch.ccaa45872a14@nixpkgs.nixlore.dev>
In-Reply-To: <69288@nixpkgs.nixlore.dev>
References: <69288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69288/commits/ccaa45872a144a9e35d646382af71812e8d80280
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vcard/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/vcard/default.nix

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
new file mode 100644
index 000000000000..98e5c3427681
--- /dev/null
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, isPy27, lib, mock, python-dateutil }:
+
+buildPythonPackage rec {
+  pname = "vcard";
+  version = "0.13.0";
+
+  disabled = isPy27;
+
+  propagatedBuildInputs = [ python-dateutil ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "bac00f830900ca983e02aa8cd8140109cea68a64bd582aece41ebd3f15dbce5a";
+  };
+
+  checkInputs =  [ mock ];
+  checkPhase = "python -m unittest discover test";
+
+  meta = with lib; {
+    homepage = https://gitlab.com/victor-engmark/vcard;
+    description = "vCard validator, class and utility functions";
+    license = licenses.agpl3Plus;
+    maintainers = [ maintainers.l0b0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5f2b7674d4b..91301cdc7c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24457,6 +24457,8 @@ in
     ffmpeg = ffmpeg_2;
   };
 
+  vcard = with python3Packages; toPythonApplication vcard;
+
   vice = callPackage ../misc/emulators/vice {
     giflib = giflib_4_1;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59b0819eb362..df6fd27facbe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6263,6 +6263,8 @@ in {
 
   stringcase = callPackage ../development/python-modules/stringcase { };
 
+  vcard = callPackage ../development/python-modules/vcard { };
+
   webrtcvad = callPackage ../development/python-modules/webrtcvad { };
 
   wget = callPackage ../development/python-modules/wget { };
