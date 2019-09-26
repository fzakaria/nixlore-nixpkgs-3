From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: build with python3
Date: Thu, 26 Sep 2019 01:59:51 +0000
Message-ID: <69444.patch.f754ade06b23@nixpkgs.nixlore.dev>
In-Reply-To: <69444@nixpkgs.nixlore.dev>
References: <69444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69444/commits/f754ade06b23f1e39add5897a7aa20245d2b9e4c
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fail2ban/default.nix   | 22 +++++++++++---------
 pkgs/tools/security/fail2ban/python3.patch | 24 ++++++++++++++++++++++
 2 files changed, 36 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/tools/security/fail2ban/python3.patch

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index 324ac46b0841..eb143ca21acd 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -1,10 +1,11 @@
-{ stdenv, fetchFromGitHub, python, pythonPackages, gamin }:
+{ stdenv, fetchFromGitHub
+, gamin, python3Packages }:
 
-let version = "0.10.4"; in
+with python3Packages;
 
-pythonPackages.buildPythonApplication {
+buildPythonApplication rec {
   pname = "fail2ban";
-  inherit version;
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     owner  = "fail2ban";
@@ -13,9 +14,12 @@ pythonPackages.buildPythonApplication {
     sha256 = "07ik6rm856q0ic2r7vbg6j3hsdcdgkv44hh5ck0c2y21fqwrck3l";
   };
 
-  propagatedBuildInputs = [ gamin ]
-    ++ (stdenv.lib.optional stdenv.isLinux pythonPackages.systemd);
+  patches = [
+    ./python3.patch
+  ];
 
+  propagatedBuildInputs = [ gamin ]
+    ++ stdenv.lib.optionals stdenv.isLinux [ systemd pyinotify dnspython ];
   preConfigure = ''
     for i in config/action.d/sendmail*.conf; do
       substituteInPlace $i \
@@ -36,11 +40,9 @@ pythonPackages.buildPythonApplication {
     ${python}/bin/${python.executable} setup.py install_data --install-dir=$out --root=$out
   '';
 
-  postInstall = let
-    sitePackages = "$out/lib/${python.libPrefix}/site-packages";
-  in ''
+  postInstall = ''
     # see https://github.com/NixOS/nixpkgs/issues/4968
-    rm -rf ${sitePackages}/etc ${sitePackages}/usr ${sitePackages}/var;
+    rm -rf $out/lib/${python.libPrefix}/site-packages/{etc,usr,var}
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/security/fail2ban/python3.patch b/pkgs/tools/security/fail2ban/python3.patch
new file mode 100644
index 000000000000..60a971650b42
--- /dev/null
+++ b/pkgs/tools/security/fail2ban/python3.patch
@@ -0,0 +1,24 @@
+From 657b147c0d7830f3600f3dc7feaa4815a7e19fde Mon Sep 17 00:00:00 2001
+From: sebres <serg.brester@sebres.de>
+Date: Wed, 10 Oct 2018 12:25:53 +0200
+Subject: [PATCH] fixed dependency issue if setup invoked using python 3.x:
+ invocation of 2to3 takes place after setup (and __init__.py) loaded; closes
+ gh-2255.
+
+---
+ fail2ban/__init__.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/fail2ban/__init__.py b/fail2ban/__init__.py
+index fa6dcf77b..61789a45f 100644
+--- a/fail2ban/__init__.py
++++ b/fail2ban/__init__.py
+@@ -82,7 +82,7 @@ def _root_notice(msg, *args, **kwargs):
+ 
+ # short names for pure numeric log-level ("Level 25" could be truncated by short formats):
+ def _init():
+-	for i in xrange(50):
++	for i in range(50):
+ 		if logging.getLevelName(i).startswith('Level'):
+ 			logging.addLevelName(i, '#%02d-Lev.' % i)
+ _init()
