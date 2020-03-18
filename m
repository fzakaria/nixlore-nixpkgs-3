From: "Joseph Morag" <jm4157@columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mir_eval: init at 0.5
Date: Wed, 18 Mar 2020 23:20:28 +0000
Message-ID: <82892.patch.3ab201fada20@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892/commits/3ab201fada20fc596382e1f7fae2a80408ac21dd
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mir_eval/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/mir_eval/default.nix

diff --git a/pkgs/development/python-modules/mir_eval/default.nix b/pkgs/development/python-modules/mir_eval/default.nix
new file mode 100644
index 000000000000..61e6f567d231
--- /dev/null
+++ b/pkgs/development/python-modules/mir_eval/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi, numpy, scipy, future, six, matplotlib
+}:
+
+buildPythonPackage rec {
+  pname = "mir_eval";
+  version = "0.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b656eed19311fb8d73a7fa85e9dbc613cca255ff2342fbd3ebcedfec4ef73c5e";
+  };
+
+  propagatedBuildInputs = [ numpy scipy future six ];
+  checkInputs = [ matplotlib ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/craffel/mir_eval";
+    description = ''
+      Evaluation functions for music/audio information retrieval/signal processing algorithms.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ jmorag ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40b42fbca78c..8b323e22cf86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2995,6 +2995,8 @@ in {
 
   midiutil = callPackage ../development/python-modules/midiutil {};
 
+  mir_eval = callPackage ../development/python-modules/mir_eval { };
+
   misaka = callPackage ../development/python-modules/misaka {};
 
   mlrose = callPackage ../development/python-modules/mlrose { };
