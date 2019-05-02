From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] pythonPackages.retype: init at 17.12.0
Date: Thu, 02 May 2019 16:23:59 +0000
Message-ID: <60775.patch.f5c411bf6c3c@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/f5c411bf6c3cb5abe478c0cb30f878a07fba0ee4
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retype/default.nix         | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/retype/default.nix

diff --git a/pkgs/development/python-modules/retype/default.nix b/pkgs/development/python-modules/retype/default.nix
new file mode 100644
index 000000000000..b27c85858eb0
--- /dev/null
+++ b/pkgs/development/python-modules/retype/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi
+, click, typed-ast, lib
+}:
+
+buildPythonPackage rec {
+  pname = "retype";
+  version = "17.12.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "09xkr6h7fmhr3r3jzbhv8d6gq1zzpgbbffk033cmyvxyxxxpcjxn";
+  };
+
+  propagatedBuildInputs = [ click typed-ast ];
+
+  meta = with lib; {
+    description = "Re-apply type annotations from .pyi stubs to your codebase";
+    license = licenses.mit;
+    homepage = https://github.com/ambv/retype;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 181ab38c4106..3e8982d8ebcf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2348,6 +2348,8 @@ in {
 
   rethinkdb = callPackage ../development/python-modules/rethinkdb { };
 
+  retype = callPackage ../development/python-modules/retype { };
+
   roman = callPackage ../development/python-modules/roman { };
 
   librosa = callPackage ../development/python-modules/librosa { };
