From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new: python-modules/tinytag at 1.2.2
Date: Sat, 22 Jun 2019 16:10:08 +0000
Message-ID: <63661.patch.cc8151dbc55a@nixpkgs.nixlore.dev>
In-Reply-To: <63661@nixpkgs.nixlore.dev>
References: <63661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63661/commits/cc8151dbc55a6473589b63dcacd5b8766bd5c452
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinytag/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinytag/default.nix

diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
new file mode 100644
index 000000000000..3f564df6cdc3
--- /dev/null
+++ b/pkgs/development/python-modules/tinytag/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchPypi, substituteAll, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  version = "1.2.2";
+  pname = "tinytag";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256:0r2pazrqq9lxy3an7vvafc6whglnawx2mi8x75gnrr56a02xpr8h";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    twine
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Read music meta data and length of MP3, OGG, OPUS, MP4, M4A, FLAC, WMA and Wave files with python 2 or 3";
+    homepage = "https://github.com/devsnd/tinytag";
+    license = licenses.mit;
+    maintainers = [ maintainers.deepfire ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b693d5578cf3..e8209e5eee2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -977,6 +977,8 @@ in {
 
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
 
+  tinytag = callPackage ../development/python-modules/tinytag {};
+
   trueskill = callPackage ../development/python-modules/trueskill { };
 
   trustme = callPackage ../development/python-modules/trustme {};
