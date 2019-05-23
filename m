From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] pythonPackages.pony: init at 0.7.10
Date: Thu, 23 May 2019 22:12:30 +0000
Message-ID: <61977.patch.f175597d4d55@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/f175597d4d55b6c242ae81de0f2e3c46bce4d709
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pony/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pony/default.nix

diff --git a/pkgs/development/python-modules/pony/default.nix b/pkgs/development/python-modules/pony/default.nix
new file mode 100644
index 000000000000..4ef6ad2e99f6
--- /dev/null
+++ b/pkgs/development/python-modules/pony/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pony";
+  version = "0.7.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "127yhqc3vjayl7070qvyvcsm08kj1sbq98n7pcmqr782296rvfsm";
+  };
+
+  # propagatedBuildInputs = [];
+
+  meta = with stdenv.lib; {
+    description = "Pony ORM is easy to use and powerful object-relational mapper";
+    longDescription = ''
+      Using Pony, developers can create and maintain database-oriented software
+      applications faster and with less effort. One of the most interesting
+      features of Pony is its ability to write queries to the database using
+      generator expressions. Pony then analyzes the abstract syntax tree of a
+      generator and translates it to its SQL equivalent.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/ponyorm/pony;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd33f207a6e6..e6b67dc0aae3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2661,6 +2661,8 @@ in {
 
   flask-babelex = callPackage ../development/python-modules/flask-babelex { };
 
+  pony = callPackage ../development/python-modules/pony { };
+
   flask-bootstrap = callPackage ../development/python-modules/flask-bootstrap { };
 
   flask-caching = callPackage ../development/python-modules/flask-caching { };
