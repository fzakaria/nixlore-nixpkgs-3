From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.pyext: init at 0.7
Date: Tue, 21 Feb 2017 13:17:20 +0000
Message-ID: <23040.patch.0ee58916d6bf@nixpkgs.nixlore.dev>
In-Reply-To: <23040@nixpkgs.nixlore.dev>
References: <23040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23040/commits/0ee58916d6bfac8bebbdeca1f1ce08def75adb79
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyext/default.nix          | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyext/default.nix

diff --git a/pkgs/development/python-modules/pyext/default.nix b/pkgs/development/python-modules/pyext/default.nix
new file mode 100644
index 000000000000..6f03a2edf797
--- /dev/null
+++ b/pkgs/development/python-modules/pyext/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+    name = pname + "-" + version;
+    pname = "pyext";
+    version = "0.7";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1pvwjkrjqajzh4wiiw1mzqp0bb81cqc2gk23nj24m32fpqssc676";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Simple Python extensions.";
+      homepage = "https://github.com/kirbyfan64/PyExt";
+      license = licenses.mit;
+      maintainers = with maintainers; [ edwtjo ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3561a93a2b65..29c37db945db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20164,6 +20164,8 @@ in {
     };
   };
 
+  pyext = callPackage ../development/python-modules/pyext { };
+
   pyfantom = buildPythonPackage rec {
      name = "pyfantom-${version}";
      version = "unstable-2013-12-18";
