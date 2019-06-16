From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.releases: init at 1.6.1
Date: Sun, 16 Jun 2019 19:49:41 +0000
Message-ID: <63237.patch.aa236f22dc35@nixpkgs.nixlore.dev>
In-Reply-To: <63237@nixpkgs.nixlore.dev>
References: <63237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63237/commits/aa236f22dc35e135c77f313b9286aadfa6611836
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/releases/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/releases/default.nix

diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
new file mode 100644
index 000000000000..36c588f72607
--- /dev/null
+++ b/pkgs/development/python-modules/releases/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+, sphinx
+, semantic-version
+}:
+
+buildPythonPackage rec {
+  version = "1.6.1";
+  pname = "releases";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0m6skhfdjmfgwn7f3dhzdwa6sxamy0fzbn319vf42b86mdik26vs";
+  };
+
+  propagatedBuildInputs = [ semantic-version sphinx ];
+
+  # Use compatible sphinx versions
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "sphinx>=1.3,<1.8" "sphinx ~= 1.3"
+  '';
+
+  # Tests excluded from sdist package
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Sphinx extension for changelog manipulation";
+    homepage = https://github.com/bitprophet/releases;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61801eee1581..e1f82fe7ba11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -893,6 +893,8 @@ in {
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
+  releases = callPackage ../development/python-modules/releases { };
+
   reproject = callPackage ../development/python-modules/reproject { };
 
   remotecv = callPackage ../development/python-modules/remotecv { };
