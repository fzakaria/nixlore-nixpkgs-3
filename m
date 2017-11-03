From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python-language-server: init at 0.16.0
Date: Fri, 03 Nov 2017 10:57:54 +0000
Message-ID: <31180.patch.341f8f4be761@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180/commits/341f8f4be76135f690ec89acb8abb6e4d5b86f6a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides a server implementing the LSP (Language Server Protocol) to
provide editors with IDE-like capabilities. See https://langserver.org/
---
 .../python-language-server/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-language-server/default.nix

diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
new file mode 100644
index 000000000000..46eb7d88b2dc
--- /dev/null
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, jedi, mccabe, future, futures, rope, tox
+, yapf, pycodestyle, pluggy, pyflakes
+, json-rpc, pydocstyle, pytest
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, configparser ? null
+}:
+buildPythonPackage rec {
+
+  pname = "python-language-server";
+  version = "0.16.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1sp9wyna44izw0ygb4m73v5g04fhqbpypkvfc7lqzyb22dp54a2a";
+  };
+
+  postPatch = stdenv.lib.optionalString (!pythonOlder "3.0") ''
+    substituteInPlace setup.py --replace 'configparser'  ""
+  '';
+
+  propagatedBuildInputs = [
+    future
+    mccabe
+    jedi
+    json-rpc
+    yapf
+    pycodestyle
+    pydocstyle
+    pyflakes
+    pluggy
+    rope
+  ] ++ stdenv.lib.optionals (pythonOlder "3.0") [ configparser futures ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://github.com/palantir/python-language-server;
+    description = "Language Server for Python";
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5b08e9b6958..4c29f4d9ddd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -398,6 +398,8 @@ in {
 
   pytest-tornado = callPackage ../development/python-modules/pytest-tornado { };
 
+  python-language-server = callPackage ../development/python-modules/python-language-server { };
+
   python-sql = callPackage ../development/python-modules/python-sql { };
 
   python-stdnum = callPackage ../development/python-modules/python-stdnum { };
