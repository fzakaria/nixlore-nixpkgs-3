From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyslurm: remove version check
Date: Fri, 08 Feb 2019 18:23:33 +0000
Message-ID: <55455.patch.bd38512ce28c@nixpkgs.nixlore.dev>
In-Reply-To: <55455@nixpkgs.nixlore.dev>
References: <55455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55455/commits/bd38512ce28c871988f7f63160adf36ba21535bb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyslurm/default.nix            |  7 +++++++
 .../pyslurm/remove_version_check.patch            | 15 +++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyslurm/remove_version_check.patch

diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index 7d592c7b450b..f728ead9dee7 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -11,6 +11,13 @@ buildPythonPackage rec {
     sha256 = "1rymx106xa99wd4n44s7jw0w41spg39y1ji4fgn01yk7wjfrdrwg";
   };
 
+  patches = [
+    # pyslurm fails the build if the version is not within some hardcoded
+    # interval.  Because most often than not there is no real compatibility
+    # issue we are opting to disable the check.
+    ./remove_version_check.patch
+  ];
+
   buildInputs = [ cython slurm ];
   setupPyBuildFlags = [ "--slurm-lib=${slurm}/lib" "--slurm-inc=${slurm.dev}/include" ];
 
diff --git a/pkgs/development/python-modules/pyslurm/remove_version_check.patch b/pkgs/development/python-modules/pyslurm/remove_version_check.patch
new file mode 100644
index 000000000000..f96320df5c54
--- /dev/null
+++ b/pkgs/development/python-modules/pyslurm/remove_version_check.patch
@@ -0,0 +1,15 @@
+diff  a/setup.py b/setup.py
+--- a/setup.py
++++ b/setup.py
+@@ -273,10 +273,9 @@ def build():
+     if (int(SLURM_INC_VER,16) < int(__min_slurm_hex_version__,16)) or \
+         (int(SLURM_INC_VER,16) > int(__max_slurm_hex_version__,16)):
+ 
+-        fatal("Build - Incorrect slurm version detected, require Slurm-%s to slurm-%s" % (
++        warn("Build - Incorrect slurm version detected, require Slurm-%s to slurm-%s" % (
+             inc_vers2str(__min_slurm_hex_version__), inc_vers2str(__max_slurm_hex_version__)
+         ))
+-        sys.exit(-1)
+ 
+     # Test for libslurm in lib64 and then lib
+     SLURM_LIB = check_libPath(SLURM_LIB)
