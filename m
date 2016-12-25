From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.pysigset: init at 0.2.1
Date: Sun, 25 Dec 2016 00:54:19 +0000
Message-ID: <21398.patch.cb9117eecb24@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/cb9117eecb2409891ac94c5767363c8e22ba7ea4
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigset/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysigset/default.nix

diff --git a/pkgs/development/python-modules/pysigset/default.nix b/pkgs/development/python-modules/pysigset/default.nix
new file mode 100644
index 000000000000..06510dc25553
--- /dev/null
+++ b/pkgs/development/python-modules/pysigset/default.nix
@@ -0,0 +1,20 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "pysigset";
+  name = "${pname}-${version}";
+  version = "0.2.1";
+  src = pkgs.fetchurl {
+    url = "mirror://pypi/p/${pname}/${name}.tar.gz";
+    sha256 = "0f3g705r2zb09xvz81kmci4iza7ph2gqydmmv0nxqfs50msn3pw1";
+  };
+  meta = with stdenv.lib; {
+    description = "Python blocking/suspending signals under Linux/OSX using ctypes sigprocmask access";
+    homepage    = "https://github.com/ossobv/pysigset";
+    license     = licenses.gpl3Plus;
+    platforms   = platforms.linux;
+  };
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 133c10881eed..cdd1dfae9ba1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31765,6 +31765,8 @@ EOF
 
   requests-unixsocket = callPackage ../development/python-modules/requests-unixsocket { };
 
+  pysigset = callPackage ../development/python-modules/pysigset { };
+
 });
 
 in fix' (extends overrides packages)
