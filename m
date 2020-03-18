From: "Joseph Morag" <jm4157@columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mirdata: init at 0.1.2
Date: Wed, 18 Mar 2020 23:20:31 +0000
Message-ID: <82892.patch.7609a911ce12@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892/commits/7609a911ce12170b5432bb31f270ed2b8d1e4548
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mirdata/default.nix        | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/mirdata/default.nix

diff --git a/pkgs/development/python-modules/mirdata/default.nix b/pkgs/development/python-modules/mirdata/default.nix
new file mode 100644
index 000000000000..cf70605b1d53
--- /dev/null
+++ b/pkgs/development/python-modules/mirdata/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, buildPythonPackage, fetchPypi, librosa, tqdm, numpy, jams, requests
+, sortedcontainers, mir_eval, pandas, jsonschema, future }:
+
+buildPythonPackage rec {
+  pname = "mirdata";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9ebe38f2cc51a1ab640c634014f1524a5e253b0beb593eee0459f9526a50af80";
+  };
+
+  propagatedBuildInputs = [
+    tqdm
+    librosa
+    numpy
+    jams
+    requests
+    sortedcontainers
+    mir_eval
+    pandas
+    jsonschema
+    future
+  ];
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/mir-dataset-loaders/mirdata";
+    description = "common loaders for mir datasets";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jmorag ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8308c30d42c5..8e9785dc68ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3001,6 +3001,8 @@ in {
 
   mir_eval = callPackage ../development/python-modules/mir_eval { };
 
+  mirdata = callPackage ../development/python-modules/mirdata { };
+
   misaka = callPackage ../development/python-modules/misaka {};
 
   mlrose = callPackage ../development/python-modules/mlrose { };
