From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python.pkgs.pyache: init at 0.1.0
Date: Mon, 11 May 2020 20:19:40 +0000
Message-ID: <87621.patch.ea500a99c0b1@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/ea500a99c0b1645d13dadd69d9f8c0239be0d800
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for mycroft-precise.
---
 .../python-modules/pyache/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyache/default.nix

diff --git a/pkgs/development/python-modules/pyache/default.nix b/pkgs/development/python-modules/pyache/default.nix
new file mode 100644
index 000000000000..cbd966e8e7ab
--- /dev/null
+++ b/pkgs/development/python-modules/pyache/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "pyache";
+  version = "0.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m6ipm1684rllaak0q23jn0436mjwxxzcyfypirxrj702ivi7dgn";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = with lib; {
+    description = "Python numpy caching library";
+    homepage = "https://github.com/MycroftAI/pyache";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e241200b638e..61067b134b9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1101,6 +1101,8 @@ in {
 
   py_stringmatching = callPackage ../development/python-modules/py_stringmatching { };
 
+  pyache = callPackage ../development/python-modules/pyache { };
+
   pyaes = callPackage ../development/python-modules/pyaes { };
 
   pyairvisual = callPackage ../development/python-modules/pyairvisual { };
