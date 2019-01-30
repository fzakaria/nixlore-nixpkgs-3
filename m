From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coconut init at 1.4.0; prompt-toolkit init at 2.0.8
Date: Wed, 30 Jan 2019 16:47:37 +0000
Message-ID: <54952.patch.c47eee756765@nixpkgs.nixlore.dev>
In-Reply-To: <54952@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952/commits/c47eee756765ed6ea8f562810a2ed56d1eeba8b1
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coconut/default.nix        | 32 +++++++++++++++++++
 .../python-modules/prompt-toolkit/default.nix | 28 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +++
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/coconut/default.nix
 create mode 100644 pkgs/development/python-modules/prompt-toolkit/default.nix

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
new file mode 100644
index 000000000000..dbb726bbe58c
--- /dev/null
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, fetchurl
+, prompt-toolkit
+, pygments
+, pyparsing
+}:
+
+buildPythonPackage rec {
+  pname = "coconut";
+  version = "1.4.0";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/12/44/83d1db0d6a48a16ae53cc7bfa78e21bbccfc9df598fbc9de49a55df02c57/coconut-1.4.0.tar.gz";
+    sha256 = "b192c71022702b60b4c8c8dac06321a4a82e21c237ba2bb71d2edebb7540b8a9";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    pygments
+    prompt-toolkit
+    pyparsing
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://coconut-lang.org";
+    license = "Apache-2.0";
+    description = "Simple, elegant, Pythonic functional programming.";
+    maintainers = with lib.maintainers; [ bbarker ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
new file mode 100644
index 000000000000..224b02189666
--- /dev/null
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchurl
+, six
+, wcwidth
+}:
+
+buildPythonPackage rec {
+  pname = "prompt-toolkit";
+  version = "2.0.8";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/0d/f7/571edf48b2e11678fa21245369678815a965bac1d96e09fa60fe365ff79d/prompt_toolkit-2.0.8.tar.gz";
+    sha256 = "c6655a12e9b08edb8cf5aeab4815fd1e1bdea4ad73d3bbf269cf2e0c4eb75d5e";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    six
+    wcwidth
+  ];
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
+    license = "BSD-3-Clause";
+    description = "Library for building powerful interactive command lines in Python";
+    maintainers = with lib.maintainers; [ bbarker ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fbddff342a2..9ba50bc7eccb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1301,6 +1301,8 @@ in {
 
   cmdline = callPackage ../development/python-modules/cmdline { };
 
+  coconut = callPackage ../development/python-modules/coconut {};
+
   codecov = callPackage ../development/python-modules/codecov {};
 
   cogapp = callPackage ../development/python-modules/cogapp {};
@@ -1429,6 +1431,9 @@ in {
 
   pretend = callPackage ../development/python-modules/pretend { };
 
+  prompt-toolkit = callPackage ../development/python-modules/prompt-toolkit {};
+
+
   detox = callPackage ../development/python-modules/detox { };
 
   pbkdf2 = callPackage ../development/python-modules/pbkdf2 { };
