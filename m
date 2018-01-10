From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.salmon-mail: rename from salmon
Date: Wed, 10 Jan 2018 22:28:00 +0000
Message-ID: <33727.patch.1f2e24741664@nixpkgs.nixlore.dev>
In-Reply-To: <33727@nixpkgs.nixlore.dev>
References: <33727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33727/commits/1f2e24741664da7d129dfd2e1ecdb0efd901abdc
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/salmon-mail/default.nix    | 23 +++++++++++++++++
 .../python-modules/salmon/default.nix         | 25 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/salmon-mail/default.nix
 delete mode 100644 pkgs/development/python-modules/salmon/default.nix

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
new file mode 100644
index 000000000000..37c7b157ea58
--- /dev/null
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose, dnspython
+,  chardet, lmtpd, pythondaemon, six, jinja2, mock }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "salmon-mail";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1smggsnkwiqy8zjq604dkm5g0np27pdnj3szsbn8v4ja84nncq18";
+  };
+
+  checkInputs = [ nose jinja2 mock ];
+  propagatedBuildInputs = [ chardet dnspython lmtpd pythondaemon six ];
+
+  meta = with stdenv.lib; {
+    homepage = http://salmon-mail.readthedocs.org/;
+    description = "Pythonic mail application server";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/development/python-modules/salmon/default.nix b/pkgs/development/python-modules/salmon/default.nix
deleted file mode 100644
index 916fc29d2074..000000000000
--- a/pkgs/development/python-modules/salmon/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, nose, dnspython
-,  chardet, lmtpd, pythondaemon, six, jinja2, mock }:
-
-buildPythonPackage rec {
-  pname = "salmon";
-  version = "3.0.0";
-  name = "${pname}-${version}";
-
-  src = fetchFromGitHub {
-    owner = "moggers87";
-    repo = "salmon";
-    rev = version;
-    sha256 = "0ffnvvms9w5b2hkwq0ss018vadg5n7xwhc51dlrfynddhrf9p3m3";
-  };
-
-  checkInputs = [ nose jinja2 mock ];
-  propagatedBuildInputs = [ chardet dnspython lmtpd pythondaemon six ];
-
-  meta = with stdenv.lib; {
-    homepage = http://salmon-mail.readthedocs.org/;
-    description = "Pythonic mail application server";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c1cc710c13a..a601058b7c11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -354,7 +354,7 @@ in {
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
 
-  salmon = callPackage ../development/python-modules/salmon { };
+  salmon-mail = callPackage ../development/python-modules/salmon-mail { };
 
   simpleeval = callPackage ../development/python-modules/simpleeval { };
 
