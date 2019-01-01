From: "elseym" <elseym@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pybotvac: init at 0.0.12
Date: Tue, 01 Jan 2019 22:01:04 +0000
Message-ID: <53155.patch.3df9c55b47ab@nixpkgs.nixlore.dev>
In-Reply-To: <53155@nixpkgs.nixlore.dev>
References: <53155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53155/commits/3df9c55b47abfe21b4fc49acfd1836b3b4b022fa
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybotvac/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybotvac/default.nix

diff --git a/pkgs/development/python-modules/pybotvac/default.nix b/pkgs/development/python-modules/pybotvac/default.nix
new file mode 100644
index 000000000000..8bfd7668114a
--- /dev/null
+++ b/pkgs/development/python-modules/pybotvac/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, requests }:
+
+buildPythonPackage rec {
+  pname = "pybotvac";
+  version = "0.0.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12qm4w883nb6fwff6sch5l133g3irqjcrgkjhh4mz1mmz7n6xzjh";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with stdenv.lib; {
+    description = "Python package for controlling Neato pybotvac Connected vacuum robot";
+    homepage = https://github.com/stianaske/pybotvac;
+    license = licenses.mit;
+    maintainers = with maintainers; [ elseym ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29d9c965d88b..4196663b4138 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5145,6 +5145,8 @@ in {
 
   pyatv = callPackage ../development/python-modules/pyatv { };
 
+  pybotvac = callPackage ../development/python-modules/pybotvac { };
+
 });
 
 in fix' (extends overrides packages)
