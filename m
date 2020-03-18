From: "Joseph Morag" <jm4157@columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] music21: init at 5.7.2
Date: Wed, 18 Mar 2020 23:20:30 +0000
Message-ID: <82892.patch.0e7e15ccf28e@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892/commits/0e7e15ccf28e8b6bd935dd7a58f1f3c30d470e1c
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/music21/default.nix        | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/music21/default.nix

diff --git a/pkgs/development/python-modules/music21/default.nix b/pkgs/development/python-modules/music21/default.nix
new file mode 100644
index 000000000000..21bdc40aa5b5
--- /dev/null
+++ b/pkgs/development/python-modules/music21/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, joblib, matplotlib, decorator, scipy }:
+
+buildPythonPackage rec {
+  pname = "music21";
+  version = "5.7.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "360d977254c4c024da6cffbf7d4fb1ca36ba36ee516b1719a80e7141299bc8a6";
+  };
+
+  propagatedBuildInputs = [ joblib matplotlib decorator scipy ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A Toolkit for Computer-Aided Musical Analysis.";
+    homepage = "https://github.com/cuthbertLab/music21";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jmorag ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 761fdc53cce1..8308c30d42c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -900,6 +900,8 @@ in {
 
   python-mpv-jsonipc = callPackage ../development/python-modules/python-mpv-jsonipc { };
 
+  music21 = callPackage ../development/python-modules/music21 { };
+
   msal = callPackage ../development/python-modules/msal { };
 
   msal-extensions = callPackage ../development/python-modules/msal-extensions { };
