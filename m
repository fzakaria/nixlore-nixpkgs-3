From: "Patrick Hilhorst" <philhorst@science.ru.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages-mdv: init at 1.6.3
Date: Tue, 20 Mar 2018 22:01:14 +0000
Message-ID: <37495.patch.b4010ba76b58@nixpkgs.nixlore.dev>
In-Reply-To: <37495@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495/commits/b4010ba76b58ef6c98be1c32bad0b5a2216dc730
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdv/default.nix            | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/mdv/default.nix

diff --git a/pkgs/development/python-modules/mdv/default.nix b/pkgs/development/python-modules/mdv/default.nix
new file mode 100644
index 000000000000..1d2273ab12a5
--- /dev/null
+++ b/pkgs/development/python-modules/mdv/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage,
+  fetchPypi, markdown, pygments, pyyaml, docopt
+}:
+
+buildPythonPackage rec {
+  pname = "mdv";
+  version = "1.6.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x4d1gyvmdqh2zpdc415ak10d4yfli04pw4mxwfv2jnjk94d1y0k";
+  };
+
+  propagatedBuildInputs = [ markdown pygments pyyaml docopt ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/axiros/terminal_markdown_viewer;
+    description = "Terminal Markdown Viewer";
+    license = licenses.bsd;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8716b5217b35..442c8d61a0af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8810,7 +8810,7 @@ in {
   keyutils = callPackage ../development/python-modules/keyutils { };
 
   klein = callPackage ../development/python-modules/klein { };
- 
+
   koji = callPackage ../development/python-modules/koji { };
 
   kombu = buildPythonPackage rec {
@@ -20204,6 +20204,8 @@ EOF
 
   pypandoc = callPackage ../development/python-modules/pypandoc { };
 
+  mdv = callPackage ../development/python-modules/mdv { };
+
   yamllint = callPackage ../development/python-modules/yamllint { };
 
   yarl = callPackage ../development/python-modules/yarl { };
