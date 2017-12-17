From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: init camxes at 0.2
Date: Sun, 17 Dec 2017 18:15:21 +0000
Message-ID: <32769.patch.935ea8dad24d@nixpkgs.nixlore.dev>
In-Reply-To: <32769@nixpkgs.nixlore.dev>
References: <32769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32769/commits/935ea8dad24d35d3c5cb873f3146680853e6ac95
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/camxes/default.nix         | 53 +++++++++++++++++++
 .../python-modules/camxes/jbo2json.py         |  8 +++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/camxes/default.nix
 create mode 100644 pkgs/development/python-modules/camxes/jbo2json.py

diff --git a/pkgs/development/python-modules/camxes/default.nix b/pkgs/development/python-modules/camxes/default.nix
new file mode 100644
index 000000000000..3773b0cd49db
--- /dev/null
+++ b/pkgs/development/python-modules/camxes/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, jre
+, buildPythonPackage
+, fetchPypi
+, progressbar
+}:
+
+let
+  LEPL = buildPythonPackage rec {
+    pname = "LEPL";
+    version = "5.1.3";
+    name = "${pname}-${version}";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "15qksjl1shj4gp47wf21h79qcs35h9b54pgdmzj0qd88jdq5qwd8";
+    };
+  };
+in buildPythonPackage rec {
+  pname = "camxes";
+  version = "0.2";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1rhj40a60gq7giypxbhnbhlbz9if7ars1ba9vm1ak2izvdzh4mph";
+  };
+
+  postPatch = ''
+    substituteInPlace camxes/__init__.py \
+      --replace "'java'" "'java', '-Xss4m'"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin/
+    cp ${./jbo2json.py} $out/bin/jbo2json
+    chmod +x $out/bin/jbo2json
+  '';
+
+  # checkInputs = [ Attest ];
+  propagatedBuildInputs = [ jre LEPL ];
+
+  # checkPhase = ''
+  # '';
+
+  meta = with lib; {
+    description = "Python interface to camxes, the Lojban parser";
+    homepage = https://github.com/dag/python-camxes;
+    license = licenses.bsd;
+    maintainers = with maintainers; [ MostAwesomeDude ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/camxes/jbo2json.py b/pkgs/development/python-modules/camxes/jbo2json.py
new file mode 100644
index 000000000000..75b84b2e3404
--- /dev/null
+++ b/pkgs/development/python-modules/camxes/jbo2json.py
@@ -0,0 +1,8 @@
+#!/usr/bin/env python
+
+import camxes, json, sys
+
+def clean(s):
+    return s.replace("\n", " ")
+
+print json.dumps(camxes.parse(clean(sys.stdin.read())).primitive)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68f38af309cd..251241fbedf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23305,6 +23305,7 @@ EOF
 
   ephem = callPackage ../development/python-modules/ephem { };
 
+  camxes = callPackage ../development/python-modules/camxes { };
 });
 
 in fix' (extends overrides packages)
