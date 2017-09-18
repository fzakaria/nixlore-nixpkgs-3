From: "Sivaram Balakrishnan" <sivaram@iyangi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcstool: init at 0.1.31
Date: Mon, 18 Sep 2017 15:34:38 +0000
Message-ID: <29532.patch.e229d861b82c@nixpkgs.nixlore.dev>
In-Reply-To: <29532@nixpkgs.nixlore.dev>
References: <29532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29532/commits/e229d861b82c9fa8342557a04921b274de02db90
X-GitHub-Login: sivteck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds vcstool application. Initial work to get ROS2 packages on
Nix
---
 pkgs/development/tools/vcstool/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/vcstool/default.nix

diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
new file mode 100644
index 000000000000..09c040cf5a6b
--- /dev/null
+++ b/pkgs/development/tools/vcstool/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, python35Packages }:
+
+  python35Packages.buildPythonApplication rec {
+    name = "vcstool";
+    version = "0.1.31";
+    #no tests
+    doCheck = false;
+
+    propagatedBuildInputs = with python35Packages; [ pyyaml ];
+    src = fetchurl {
+        url = "mirror://pypi/v/vcstool/${name}-${version}.tar.gz";
+        sha256 = "0n2zkvy2km9ky9lljf1mq5nqyqi5qqzfy2a6sgkjg2grvsk7abxc";
+    };
+
+    meta = with stdenv.lib; {
+        description = "Provides a command line tool to invoke vcs commands on multiple repositories";
+        homepage = "https://github.com/dirk-thomas/vcstool";
+        license = licenses.bsd3;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4474b098c03..149026c8e9af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4744,6 +4744,8 @@ with pkgs;
     inherit (perlPackages) ShellCommand TestMost;
   };
 
+  vcstool = callPackage ../development/tools/vcstool { };
+
   verilator = callPackage ../applications/science/electronics/verilator {};
 
   verilog = callPackage ../applications/science/electronics/verilog {};
