From: "bbarker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] initial code drop for Gurobi
Date: Sat, 09 Dec 2017 14:31:20 +0000
Message-ID: <32513.patch.274179122337@nixpkgs.nixlore.dev>
In-Reply-To: <32513@nixpkgs.nixlore.dev>
References: <32513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32513/commits/274179122337d424e4cd8c05c3bc0155d834ad83
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gurobi/README.md   |  5 ++++
 pkgs/development/libraries/gurobi/default.nix | 26 +++++++++++++++++++
 .../libraries/gurobi/gurobi-shell.nix         | 17 ++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/gurobi/README.md
 create mode 100644 pkgs/development/libraries/gurobi/default.nix
 create mode 100644 pkgs/development/libraries/gurobi/gurobi-shell.nix

diff --git a/pkgs/development/libraries/gurobi/README.md b/pkgs/development/libraries/gurobi/README.md
new file mode 100644
index 000000000000..2b17f3ad90e6
--- /dev/null
+++ b/pkgs/development/libraries/gurobi/README.md
@@ -0,0 +1,5 @@
+The Gurobi Optimizer is a commercial optimization solver for linear programming (LP), quadratic programming (QP), quadratically constrained programming (QCP), mixed integer linear programming (MILP), mixed-integer quadratic programming (MIQP), and mixed-integer quadratically constrained programming (MIQCP).
+
+The solver is free for academic use, and licenses may easily be obtained from Gurobi's [web site](http://www.gurobi.com/registration/academic-license-reg).
+
+You can run `nix-shell gurobi-shell.nix` to try it out, then run `gurobi.sh` and try [to solve an LP](http://www.gurobi.com/documentation/7.0/quickstart_linux/reading_and_optimizing_a_m.html).
\ No newline at end of file
diff --git a/pkgs/development/libraries/gurobi/default.nix b/pkgs/development/libraries/gurobi/default.nix
new file mode 100644
index 000000000000..a5ce30dab23e
--- /dev/null
+++ b/pkgs/development/libraries/gurobi/default.nix
@@ -0,0 +1,26 @@
+with import <nixpkgs> {};
+let
+  #TODO generify over platform using hostPlatform, etc.
+  gurobiPlatform = "linux64";
+  version = "7.5.1";
+in  
+stdenv.mkDerivation {
+  pname = "gurobi";
+  version = "$version";
+  name = "gurobi-${version}";
+  description = "A commercial convex and mixed integer optimization solver";
+  src = fetchurl {
+    url = "http://packages.gurobi.com/7.5/gurobi7.5.1_${gurobiPlatform}.tar.gz";
+    sha256 = "7f5c8b0c3d3600ab7a1898f43e238a9d9a32ac1206f2917fb60be9bbb76111b6";
+  };
+  installPhase = ''
+    mkdir -p $out/${gurobiPlatform}
+    cp -R ${gurobiPlatform}/* $out/${gurobiPlatform}
+    patchelf --set-interpreter \
+      ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 $out/${gurobiPlatform}/bin/*
+    patchelf --set-rpath ${stdenv.glibc}/lib $out/${gurobiPlatform}/bin/*
+    mkdir -p $out/bin
+    ln -s $out/${gurobiPlatform}/bin/* $out/bin/
+  '';
+  GUROBI_HOME = "$out/${gurobiPlatform}";
+}
diff --git a/pkgs/development/libraries/gurobi/gurobi-shell.nix b/pkgs/development/libraries/gurobi/gurobi-shell.nix
new file mode 100644
index 000000000000..c2dcfae4ee32
--- /dev/null
+++ b/pkgs/development/libraries/gurobi/gurobi-shell.nix
@@ -0,0 +1,17 @@
+# Primarily used to test GUROBI, and as a template for other
+# shells using it.
+
+with import <nixpkgs> {};
+let
+  #TODO inherit gurobiPlatform from package
+  gurobiPlatform = "linux64";
+  myGurobi = (import ./default.nix);
+in stdenv.mkDerivation  {
+  name = "gurobi-shell";
+  buildInputs = [ myGurobi ];
+  shellHook = ''
+   export GUROBI_HOME="${myGurobi.out}/${gurobiPlatform}"
+   export GUROBI_PATH="${myGurobi.out}/${gurobiPlatform}"
+   export GRB_LICENSE_FILE="$HOME/gurobi.lic"
+  '';
+}  
\ No newline at end of file
