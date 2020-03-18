From: "Joseph Morag" <jm4157@columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jams: init at 0.3.4
Date: Wed, 18 Mar 2020 23:20:29 +0000
Message-ID: <82892.patch.184cd63de381@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892/commits/184cd63de381056409b8c99bf118b00fe758023c
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jams/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/jams/default.nix

diff --git a/pkgs/development/python-modules/jams/default.nix b/pkgs/development/python-modules/jams/default.nix
new file mode 100644
index 000000000000..66895056bee4
--- /dev/null
+++ b/pkgs/development/python-modules/jams/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, pandas, sortedcontainers, jsonschema
+, numpy, six, decorator, mir_eval, future }:
+
+buildPythonPackage rec {
+  pname = "jams";
+  version = "0.3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8bb2158bd19b4f057b8b90321b44b1dd1659c66cbebe0d4219889d31d7f888b9";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/marl/jams";
+    description =
+      "A JSON Annotated Music Specification for Reproducible MIR Research";
+    license = licenses.isc;
+    maintainers = with maintainers; [ jmorag ];
+  };
+
+  propagatedBuildInputs =
+    [ pandas sortedcontainers jsonschema numpy six decorator mir_eval future ];
+  doCheck = false;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b323e22cf86..761fdc53cce1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -812,6 +812,8 @@ in {
 
   itanium_demangler = callPackage ../development/python-modules/itanium_demangler { };
 
+  jams = callPackage ../development/python-modules/jams { };
+
   janus = callPackage ../development/python-modules/janus { };
 
   jc = callPackage ../development/python-modules/jc { };
