From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gensim: init at 2.1.0
Date: Mon, 15 May 2017 14:34:37 +0000
Message-ID: <25804.patch.590b31e11cfd@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804/commits/590b31e11cfd7abf3743338268f745e8a574842c
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gensim/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/gensim/default.nix

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
new file mode 100644
index 000000000000..9875a7860a9e
--- /dev/null
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+, numpy
+, scipy
+, six
+, smart_open
+, testfixtures
+, unittest2
+, pyro4
+, pyemd
+, scikitlearn
+, morfessor
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "gensim";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wn7bji9b80wn1yggmh7a0dlwzdjr6cp24x4p33j2rf29lxnm2kc";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    six
+    smart_open
+  ];
+  
+  buildInputs = [
+    testfixtures
+    unittest2
+    pyro4
+    pyemd
+    scikitlearn
+    morfessor
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "a Python library for topic modelling, document indexing and similarity retrieval with large corpora";
+    homepage = https://github.com/RaRe-Technologies/gensim;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95867e8ba2f2..45b925b42d42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31356,6 +31356,8 @@ EOF
 
   morfessor = callPackage ../development/python-modules/morfessor { };
 
+  gensim = callPackage ../development/python-modules/gensim { };  
+
 });
 
 in fix' (extends overrides packages)
