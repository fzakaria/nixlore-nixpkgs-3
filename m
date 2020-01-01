From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.fakeredis: init at 1.1.0
Date: Wed, 01 Jan 2020 17:51:40 +0000
Message-ID: <76789.patch.01d370db895d@nixpkgs.nixlore.dev>
In-Reply-To: <76789@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789/commits/01d370db895dcc94d715bd04e6ce5798b6c29c13
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fakeredis/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/fakeredis/default.nix

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
new file mode 100644
index 000000000000..ac8c7cf7e9c7
--- /dev/null
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, redis
+, six
+, sortedcontainers
+, lupa
+, pytest
+, hypothesis
+}:
+
+buildPythonPackage rec {
+  pname = "fakeredis";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "jamesls";
+    repo = "fakeredis";
+    rev = version;
+    sha256 = "0j2y7mxdp63ida5f5l9hc75sjz1rqdz2dm4zairg0aksqrz197qa";
+  };
+
+  propagatedBuildInputs = [
+    redis
+    six
+    sortedcontainers
+    lupa
+  ];
+
+  checkInputs = [
+    pytest
+    hypothesis
+  ];
+
+  checkPhase = ''
+    pytest -x
+  '';
+
+  meta = with lib; {
+    description = "Fake implementation of redis API for testing purposes";
+    homepage = https://github.com/jamesls/fakeredis;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bd50bd3f909..e13d7710f5d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3277,6 +3277,8 @@ in {
 
   exifread = callPackage ../development/python-modules/exifread { };
 
+  fakeredis = callPackage ../development/python-modules/fakeredis { };
+
   fastimport = callPackage ../development/python-modules/fastimport { };
 
   fastpair = callPackage ../development/python-modules/fastpair { };
