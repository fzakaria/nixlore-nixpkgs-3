From: "Unai Zalakain" <unai@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] enzyme: init at 0.4.1
Date: Thu, 18 May 2017 08:56:23 +0000
Message-ID: <25883.patch.d501166f31fb@nixpkgs.nixlore.dev>
In-Reply-To: <25883@nixpkgs.nixlore.dev>
References: <25883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25883/commits/d501166f31fb011a9fd75e57a72ff87c56089c84
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/enzyme/default.nix         | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/enzyme/default.nix

diff --git a/pkgs/development/python-modules/enzyme/default.nix b/pkgs/development/python-modules/enzyme/default.nix
new file mode 100644
index 000000000000..57894add982c
--- /dev/null
+++ b/pkgs/development/python-modules/enzyme/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, buildPythonPackage }:
+
+buildPythonPackage rec {
+  name = "enzyme-${version}";
+  version = "0.4.1";
+
+  # Tests rely on files obtained over the network
+  doCheck = false;
+
+  src = fetchurl {
+    url = "mirror://pypi/e/enzyme/${name}.tar.gz";
+    sha256 = "1fv2kh2v4lwj0hhrhj9pib1pdjh01yr4xgyljhx11l94gjlpy5pj";
+  };
+
+  meta = {
+    homepage = https://github.com/Diaoul/enzyme;
+    license = with stdenv.lib; licenses.asl20;
+    description = "Python video metadata parser";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1516ccaa94f5..a7ba3e84d3c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6471,6 +6471,8 @@ in {
     propagatedBuildInputs = with self; [ configparser ];
   };
 
+  enzyme = callPackage ../development/python-modules/enzyme {};
+
   escapism = buildPythonPackage rec {
     name = "escapism-${version}";
     version = "0.0.1";
