From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.lupa: init at 1.9
Date: Wed, 01 Jan 2020 17:51:39 +0000
Message-ID: <76789.patch.62d6a1b57132@nixpkgs.nixlore.dev>
In-Reply-To: <76789@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789/commits/62d6a1b571322433772623988ba1b9aac71923c2
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lupa/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/lupa/default.nix

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
new file mode 100644
index 000000000000..da2ff8fc0e0e
--- /dev/null
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, luajit
+, cython
+, pkg-config
+}:
+
+buildPythonPackage rec {
+  pname = "lupa";
+  version = "1.9";
+
+  src = fetchFromGitHub {
+    owner = "scoder";
+    repo = pname;
+    rev = "lupa-${version}";
+    sha256 = "1k9q2lfw3gacmz1p15xpr3paxrsf69xjmdf4lhv7m0p67j16pmyc";
+  };
+
+  nativeBuildInputs = [
+    cython
+    pkg-config
+  ];
+
+  buildInputs = [
+    luajit
+  ];
+
+  meta = with lib; {
+    description = "Python wrapper around Lua and LuaJIT";
+    homepage = https://github.com/scoder/lupa;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4893a19642c..9bd50bd3f909 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2772,6 +2772,8 @@ in {
 
   lpod = callPackage ../development/python-modules/lpod { };
 
+  lupa = callPackage ../development/python-modules/lupa { };
+
   ludios_wpull = callPackage ../development/python-modules/ludios_wpull { };
 
   luftdaten = callPackage ../development/python-modules/luftdaten { };
