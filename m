From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pythonPackages.apptools: init at 4.4.0
Date: Tue, 25 Oct 2016 11:59:32 +0000
Message-ID: <19853.patch.2418c19e4371@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/2418c19e437193ccf138d988cab1c5bdbdb9bff5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apptools/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/apptools/default.nix

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
new file mode 100644
index 000000000000..9c8a23e714d8
--- /dev/null
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, traitsui
+, configobj
+}:
+
+buildPythonPackage rec {
+  pname = "apptools";
+  name = "apptools-${version}";
+  version = "4.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "73f5c2344d8d36b81f164e9e576425749e91342cf9e8615f3d72627af0de86b7";
+  };
+
+  # No tests
+  doCheck = false;
+
+  propagatedBuildInputs = [ traitsui configobj ];
+
+  meta = {
+    description = "Application tools";
+    homepage = https://docs.enthought.com/apptools;
+    license = lib.licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 588f9651b071..2585f2e6782f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -588,6 +588,8 @@ in {
     };
   };
 
+  apptools = callPackage ../development/python-modules/apptools { };
+
   apsw = callPackage ../development/python-modules/apsw {};
 
   astor = callPackage ../development/python-modules/astor {};
