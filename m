From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vincenty: init at 0.1.4
Date: Tue, 09 Jan 2018 22:31:19 +0000
Message-ID: <33675.patch.a474a711be78@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675/commits/a474a711be78a6af1bd0ef00e0dbfe0fadd77b5b
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vincenty/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/vincenty/default.nix

diff --git a/pkgs/development/python-modules/vincenty/default.nix b/pkgs/development/python-modules/vincenty/default.nix
new file mode 100644
index 000000000000..0d10dbb97735
--- /dev/null
+++ b/pkgs/development/python-modules/vincenty/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchPypi, buildPythonApplication }:
+
+buildPythonApplication rec {
+  name = "${pname}-${version}";
+  version = "0.1.4";
+  pname = "vincenty";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "0nkqhbhrqar4jab7rvxfyjh2sh8d9v6ir861f6yrqdjzhggg58pa";
+  };
+
+  # Project does not have any tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/maurycyp/vincenty/;
+    description = " Calculate the geographical distance between 2 points with extreme accuracy";
+    license = licenses.unlicense;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ f-breidenstein ];
+  };
+}
+
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47563ac163b3..957a0bb006a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22591,6 +22591,8 @@ EOF
 
   vine = callPackage ../development/python-modules/vine { };
 
+  vincenty = callPackage ../development/python-modules/vincenty { };
+
   wp_export_parser = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "wp_export_parser";
