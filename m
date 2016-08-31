From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/59] nix-run-test: init
Date: Wed, 31 Aug 2016 05:14:46 +0000
Message-ID: <18142.patch.d744e182b0a7@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/d744e182b0a7f029adde57c9b2e46c362cefdc1b
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-run-test/default.nix                  | 17 ++++++
 .../nix-run-test/nix-run-test.sh              | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-run-test/default.nix
 create mode 100644 pkgs/tools/package-management/nix-run-test/nix-run-test.sh

diff --git a/pkgs/tools/package-management/nix-run-test/default.nix b/pkgs/tools/package-management/nix-run-test/default.nix
new file mode 100644
index 000000000000..631656915b70
--- /dev/null
+++ b/pkgs/tools/package-management/nix-run-test/default.nix
@@ -0,0 +1,17 @@
+{ substituteAll, lib, nix }:
+
+substituteAll {
+  name = "nix-run-test";
+
+  dir = "bin";
+  isExecutable = true;
+
+  src = ./nix-run-test.sh;
+
+  meta = {
+    description = "Tool to run nix tests";
+    maintainers = [ lib.maintainers.ericsagnes ];
+    license     = lib.licenses.mit;
+    platforms   = nix.meta.platforms;
+  };
+}
diff --git a/pkgs/tools/package-management/nix-run-test/nix-run-test.sh b/pkgs/tools/package-management/nix-run-test/nix-run-test.sh
new file mode 100644
index 000000000000..382eec37f469
--- /dev/null
+++ b/pkgs/tools/package-management/nix-run-test/nix-run-test.sh
@@ -0,0 +1,54 @@
+#! @shell@ -e
+
+# Shows the usage of this command to the user
+
+display_usage() {
+    echo -e "Run a Nix test in a virtual machine.\nTests can be set to run interactively with the [-i|--interactive] flag."
+    echo -e "\nUsage:\nnix-run-test [-i|--interactive] TEST\n"
+    exit 0
+}
+
+# Parse valid argument options
+
+PARAMS=`getopt -n $0 -o i,h -l interactive,help -- "$@"`
+
+interactive="false"
+
+if [ $? != 0 ]
+then
+    display_usage
+    exit 1
+fi
+
+eval set -- "$PARAMS"
+
+# Evaluate valid options
+
+while [ "$1" != "--" ]
+do
+    case "$1" in
+	-i|--interactive)
+	    interactive="true"
+	    ;;
+	-h|--help)
+	    display_usage
+	    ;;
+    esac
+    
+    shift
+done
+
+shift
+
+# Validate the given options
+
+if [ "$1" = "" ]
+then
+    display_usage
+else
+    testExpr=$(readlink -f $1)
+fi
+
+# Run the test
+
+nix-build -E "with import <nixpkgs/lib/testing> {}; callTest $testExpr { interactive = $interactive; }"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e71475bbf2bf..f1b11c03dbb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16882,6 +16882,8 @@ in
     nix-prefetch-zip
     nix-prefetch-scripts;
 
+  nix-run-test = callPackage ../tools/package-management/nix-run-test { };
+
   nix-template-rpm = callPackage ../build-support/templaterpm { inherit (pythonPackages) python toposort; };
 
   nix-repl = callPackage ../tools/package-management/nix-repl { };
