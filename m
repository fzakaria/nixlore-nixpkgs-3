From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 00:54:24 +0000
Message-ID: <21398.patch.f66bef78d49f@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/f66bef78d49f56167fc9ee599cec283081023191
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../python-modules/voltron/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/voltron/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7ed8ae953bc0..3a83417f1129 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -370,6 +370,7 @@
   psibi = "Sibi <sibi@psibi.in>";
   pstn = "Philipp Steinpaß <philipp@xndr.de>";
   pSub = "Pascal Wittmann <mail@pascal-wittmann.de>";
+  psychomario = "Rory McNamara <rory@rorym.cnamara.com>";
   puffnfresh = "Brian McKenna <brian@brianmckenna.org>";
   pxc = "Patrick Callahan <patrick.callahan@latitudeengineering.com>";
   qknight = "Joachim Schiele <js@lastlog.de>";
diff --git a/pkgs/development/python-modules/voltron/default.nix b/pkgs/development/python-modules/voltron/default.nix
new file mode 100644
index 000000000000..5098d4879243
--- /dev/null
+++ b/pkgs/development/python-modules/voltron/default.nix
@@ -0,0 +1,38 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage, isPy3k,
+nose, mock, pexpect,
+requests-unixsocket, pysigset, blessed, Flask-RESTful, scruffington, pygments, requests, requests2
+}:
+
+buildPythonPackage rec {
+    name = "voltron-${version}";
+    version = "0.1.7";
+    src = pkgs.fetchurl {
+        # github release not PyPI so we have tests
+        url = "https://github.com/snare/voltron/archive/v${version}.tar.gz";
+        sha256 = "0qvznkrr2m90x96ac246kwxqrkpvwda0fh6zrqnnf1dwbszdl699";
+    };
+    # fails in tests.gdb_cli_tests.test_disassemble
+    # and because of wrong lldb version, mitigated in sed below
+    doCheck = false;
+    # $HOME is by default not a valid dir, so we have to set that too
+    # https://github.com/NixOS/nixpkgs/issues/12591
+    # taken from the voltron .travis.yml
+    checkPhase = ''
+      export HOME=$TMPDIR
+      mkdir ~/.voltron/
+      echo '{"general":{"debug_logging":true}}' >~/.voltron/config
+      sed -i "s|p = pexpect.spawn('lldb-3.4')|p = pexpect.spawn('lldb')|" tests/lldb_cli_tests.py
+      nosetests
+    '';
+    meta = with stdenv.lib; {
+        description = "A hacky debugger UI for hackers";
+        homepage    = "https://github.com/snare/voltron";
+        license     = licenses.mit;
+        platforms   = platforms.all;
+    };
+    buildInputs = [ nose mock pexpect ];
+    propagatedBuildInputs = [ requests-unixsocket pysigset blessed Flask-RESTful scruffington pygments pkgs.llvmPackages.lldb pkgs.gdb ]
+        ++ (if isPy3k then [requests2] else [requests]);
+    maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c7af8ed1a74..43e0ae74cba4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31775,6 +31775,8 @@ EOF
 
   scruffington = callPackage ../development/python-modules/scruffington { };
 
+  voltron = callPackage ../development/python-modules/voltron { };
+
 });
 
 in fix' (extends overrides packages)
