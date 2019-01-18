From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python: sphinxcontrib-wavedrom: init at 2.0.0
Date: Fri, 18 Jan 2019 01:01:06 +0000
Message-ID: <54234.patch.8ac6bb8c59b7@nixpkgs.nixlore.dev>
In-Reply-To: <54234@nixpkgs.nixlore.dev>
References: <54234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54234/commits/8ac6bb8c59b7defb166565c74d99ab06df1abeb6
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-wavedrom/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
new file mode 100644
index 000000000000..96f1fa075ed1
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cairosvg
+, python
+, sphinx
+, wavedrom
+, xcffib
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-wavedrom";
+  version = "2.0.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0nk36zqq5ipxqx9izz2iazb3iraasanv3nm05bjr21gw42zgkz22";
+  };
+
+  propagatedBuildInputs = [
+    cairosvg
+    sphinx
+    wavedrom
+    xcffib
+  ];
+
+  meta = {
+    description = "A sphinx extension that allows generating wavedrom diagrams based on their textual representation";
+    homepage = https://github.com/bavovanachte/sphinx-wavedrom;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ clacke ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea279e593e4a..5ffb3f93fde5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4052,6 +4052,8 @@ in {
 
   sphinx = callPackage ../development/python-modules/sphinx { };
 
+  sphinxcontrib-wavedrom = callPackage ../development/python-modules/sphinxcontrib-wavedrom { };
+
   sphinxcontrib-websupport = callPackage ../development/python-modules/sphinxcontrib-websupport { };
 
   hieroglyph = callPackage ../development/python-modules/hieroglyph { };
