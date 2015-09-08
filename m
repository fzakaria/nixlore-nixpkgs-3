From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathics: Fix unit tests
Date: Tue, 08 Sep 2015 05:07:36 +0000
Message-ID: <9712.patch.3ebe52461fbd@nixpkgs.nixlore.dev>
In-Reply-To: <9712@nixpkgs.nixlore.dev>
References: <9712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9712/commits/3ebe52461fbd4854d4ae37080d6c2c17be9f1910
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled two tests that require a preinstalled build of Mathics to
work, which is incompatible with the way nix runs them.
---
 .../mathics/disable_console_tests.patch       | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/mathics/disable_console_tests.patch

diff --git a/pkgs/development/python-modules/mathics/disable_console_tests.patch b/pkgs/development/python-modules/mathics/disable_console_tests.patch
new file mode 100644
index 000000000000..6e20686fc41a
--- /dev/null
+++ b/pkgs/development/python-modules/mathics/disable_console_tests.patch
@@ -0,0 +1,21 @@
+These tests require that Mathics already be installed to work,
+which is not true when nix runs them.
+
+--- a/test/test_console.py	2015-09-07 21:41:08.530501979 -0700
++++ b/test/test_console.py	2015-09-07 21:42:44.082176084 -0700
+@@ -13,6 +13,7 @@
+         os.environ["TERM"] = "dumb"
+         self.console = pexpect.spawn('python2 mathics/main.py --color NOCOLOR')
+ 
++    @unittest.expectedFailure
+     def testLaunch(self):
+         cons = self.console
+ 
+@@ -41,6 +42,7 @@
+             'Quit by pressing CONTROL-D\r\n'
+             '\r\n')
+ 
++    @unittest.expectedFailure
+     def testPrompt(self):
+         cons = self.console
+         cons.expect('Quit by pressing CONTROL-D\r\n\r\n')
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ca2faec8ef1..48f217d76aec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7905,6 +7905,9 @@ let
   mathics = buildPythonPackage rec {
     name = "mathics-${version}";
     version = "0.8";
+
+    disabled = isPy3k;
+
     src = pkgs.fetchFromGitHub {
       owner = "mathics";
       repo = "Mathics";
@@ -7912,6 +7915,8 @@ let
       sha256 = "1hyrxnhxw35vn00k55hp9bkg8vg4dsphrpfg1yg4cn53y78rk1im";
     };
 
+    patches = [ ../development/python-modules/mathics/disable_console_tests.patch ];
+
     buildInputs = with self; [ pexpect ];
 
     propagatedBuildInputs = with self; [
