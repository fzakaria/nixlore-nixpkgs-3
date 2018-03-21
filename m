From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add submodules and update packages to use them
Date: Wed, 21 Mar 2018 04:06:37 +0000
Message-ID: <37527.patch.5122dc416ff0@nixpkgs.nixlore.dev>
In-Reply-To: <37527@nixpkgs.nixlore.dev>
References: <37527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37527/commits/5122dc416ff0b67d7cc8f84b5411008ecba4485e
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous commit message for details.
---
 .gitmodules                                         |  6 ++++++
 pkgs/development/python-modules/linuxfd/default.nix |  7 ++-----
 pkgs/tools/system/supervise/default.nix             | 12 +++++++-----
 sources/development/python-modules/linuxfd          |  1 +
 sources/tools/system/supervise                      |  1 +
 5 files changed, 17 insertions(+), 10 deletions(-)
 create mode 100644 .gitmodules
 create mode 160000 sources/development/python-modules/linuxfd
 create mode 160000 sources/tools/system/supervise

diff --git a/.gitmodules b/.gitmodules
new file mode 100644
index 000000000000..80a1f5505795
--- /dev/null
+++ b/.gitmodules
@@ -0,0 +1,6 @@
+[submodule "sources/tools/system/supervise"]
+	path = sources/tools/system/supervise
+	url = https://github.com/catern/supervise.git
+[submodule "sources/development/python-modules/linuxfd"]
+	path = sources/development/python-modules/linuxfd
+	url = https://github.com/FrankAbelbeck/linuxfd.git
diff --git a/pkgs/development/python-modules/linuxfd/default.nix b/pkgs/development/python-modules/linuxfd/default.nix
index 16a397136726..5fdfba77263e 100644
--- a/pkgs/development/python-modules/linuxfd/default.nix
+++ b/pkgs/development/python-modules/linuxfd/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchsubmodule
 }:
 
 buildPythonPackage rec {
@@ -9,10 +9,7 @@ buildPythonPackage rec {
 
   name = "${pname}-${version}";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b8bf6847b5c8e50e0842024d2911bfc1048db9abf37582a310cd57070971d692";
-  };
+  src = fetchsubmodule "development/python-modules/linuxfd";
 
   # no tests
   doCheck = false;
diff --git a/pkgs/tools/system/supervise/default.nix b/pkgs/tools/system/supervise/default.nix
index 81e3a2b8792b..cf86c50109df 100644
--- a/pkgs/tools/system/supervise/default.nix
+++ b/pkgs/tools/system/supervise/default.nix
@@ -1,14 +1,16 @@
-{ stdenv, fetchzip }:
+{ stdenv
+, fetchsubmodule
+, autoreconfHook
+}:
 
 stdenv.mkDerivation rec {
 
   name = "supervise-${version}";
   version = "1.4.0";
 
-  src = fetchzip {
-    url = "https://github.com/catern/supervise/releases/download/v${version}/supervise-${version}.tar.gz";
-    sha256 = "0jk6q2f67pfs18ah040lmsbvbrnjap7w04jjddsfn1j5bcrvs13x";
-  };
+  src = fetchsubmodule "tools/system/supervise";
+
+  # buildInputs = [ autoreconfHook ];
 
   meta = with stdenv.lib; {
     homepage = https://github.com/catern/supervise;
diff --git a/sources/development/python-modules/linuxfd b/sources/development/python-modules/linuxfd
new file mode 160000
index 000000000000..aeb3ae620070
--- /dev/null
+++ b/sources/development/python-modules/linuxfd
@@ -0,0 +1 @@
+Subproject commit aeb3ae620070af1515c8eb8f391e5434dd4184c5
diff --git a/sources/tools/system/supervise b/sources/tools/system/supervise
new file mode 160000
index 000000000000..9e524999f86f
--- /dev/null
+++ b/sources/tools/system/supervise
@@ -0,0 +1 @@
+Subproject commit 9e524999f86f1668ccb25f9000a48052f41ada0a
