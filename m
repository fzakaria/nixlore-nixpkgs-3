From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] patch the package and hardcode the paths to libraries
Date: Tue, 30 Jul 2019 20:34:27 +0000
Message-ID: <65613.patch.fb7890c7fd30@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613/commits/fb7890c7fd300f1766af263e0fc21e4917b68d4b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datatable/default.nix      | 11 +++++
 .../datatable/fix-darwin-build.patch          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/datatable/fix-darwin-build.patch

diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 52d101f00236..9f81d328fa36 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -5,6 +5,8 @@
 , pythonOlder
 , llvm
 , openmp
+, libcxx
+, libcxxabi
 , typesentry
 , blessed
 , pytest
@@ -19,6 +21,15 @@ buildPythonPackage rec {
     sha256 = "1s8z81zffrckvdwrrl0pkjc7gsdvjxw59xgg6ck81dl7gkh5grjk";
   };
 
+  patches = lib.optionals stdenv.isDarwin [ ./fix-darwin-build.patch ];
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace ci/setup_utils.py \
+      --subst-var-by libomp.dylib ${lib.getLib openmp}/lib/libomp.dylib \
+      --subst-var-by libc++.1.dylib ${lib.getLib libcxx}/lib/libc++.1.dylib \
+      --subst-var-by libc++abi.dylib ${lib.getLib libcxxabi}/lib/libc++abi.dylib
+  '';
+
   disabled = pythonOlder "3.5";
 
   propagatedBuildInputs = [ typesentry blessed ];
diff --git a/pkgs/development/python-modules/datatable/fix-darwin-build.patch b/pkgs/development/python-modules/datatable/fix-darwin-build.patch
new file mode 100644
index 000000000000..6f9cb54b3dc2
--- /dev/null
+++ b/pkgs/development/python-modules/datatable/fix-darwin-build.patch
@@ -0,0 +1,43 @@
+diff --git a/ci/setup_utils.py b/ci/setup_utils.py
+index 66b385a..6255af0 100644
+--- a/ci/setup_utils.py
++++ b/ci/setup_utils.py
+@@ -600,37 +600,7 @@ def find_linked_dynamic_libraries():
+     them as a list of absolute paths.
+     """
+     with TaskContext("Find the required dynamic libraries") as log:
+-        llvm = get_llvm()
+-        libs = required_link_libraries()
+-        resolved = []
+-        for libname in libs:
+-            if llvm:
+-                fullpath = os.path.join(llvm, "lib", libname)
+-                if os.path.isfile(fullpath):
+-                    resolved.append(fullpath)
+-                    log.info("Library `%s` found at %s" % (libname, fullpath))
+-                    continue
+-                else:
+-                    log.info("%s does not exist" % fullpath)
+-            # Rely on the shell `locate` command to find the dynamic libraries.
+-            proc = subprocess.Popen(["locate", libname], stdout=subprocess.PIPE,
+-                                    stderr=subprocess.PIPE)
+-            stdout, stderr = proc.communicate()
+-            if proc.returncode == 0:
+-                results = stdout.decode().strip().split("\n")
+-                results = [r for r in results if r]
+-                if results:
+-                    results.sort(key=len)
+-                    fullpath = results[0]
+-                    assert os.path.isfile(fullpath), "Invalid path: %r" % (fullpath,)
+-                    resolved.append(fullpath)
+-                    log.info("Library `%s` found at %s" % (libname, fullpath))
+-                    continue
+-                else:
+-                    log.fatal("Cannot locate dynamic library `%s`" % libname)
+-            else:
+-                log.fatal("`locate` command returned the following error:\n%s"
+-                          % stderr.decode())
++        resolved = ["@libomp.dylib@", "@libc++.1.dylib@", "@libc++abi.dylib@"]
+         return resolved
+ 
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79e48c5e10e4..effb1769f5e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -483,7 +483,7 @@ in {
   btchip = callPackage ../development/python-modules/btchip { };
 
   datatable = callPackage ../development/python-modules/datatable {
-    openmp = pkgs.llvmPackages.openmp;
+    inherit (pkgs.llvmPackages) openmp libcxx libcxxabi;
   };
 
   datamodeldict = callPackage ../development/python-modules/datamodeldict { };
