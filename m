From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.osqp: init at 2.0a1
Date: Sun, 14 Apr 2019 20:23:38 +0000
Message-ID: <59518.patch.fdeb5cbdbe0d@nixpkgs.nixlore.dev>
In-Reply-To: <59518@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518/commits/fdeb5cbdbe0d3a83eb2baab77217e42d20f3db62
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osqp/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/osqp/default.nix

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
new file mode 100644
index 000000000000..60021bf93645
--- /dev/null
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -0,0 +1,26 @@
+{ buildPythonPackage, fetchFromGitHub, lib, numpy, scipy, future, cmake }:
+
+buildPythonPackage rec {
+  pname = "osqp-python";
+  version = "2.0a1";
+
+  nativeBuildInputs = [ cmake ];
+  dontUseCmakeConfigure = true;
+
+  propagatedBuildInputs = [ numpy future scipy ];
+
+  src = fetchFromGitHub {
+    owner = "oxfordcontrol";
+    repo = "osqp-python";
+    rev = "v0.5.0";
+    fetchSubmodules = true;
+    sha256 = "1x65mmm9sq189ncgm1fha245krk2y7aq0gw3g1fld0z36zrs9ynz";
+  };
+
+  meta = {
+    description = "Python interface for OSQP";
+    homepage = https://osqp.org;
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.teh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25b8d1d64742..3f6e1cb0662b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -805,6 +805,8 @@ in {
 
   osmnx = callPackage ../development/python-modules/osmnx { };
 
+  osqp = callPackage ../development/python-modules/osqp { };
+
   outcome = callPackage ../development/python-modules/outcome {};
 
   ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito {
