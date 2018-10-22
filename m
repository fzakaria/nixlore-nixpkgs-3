From: "Grischa Wende" <lokke@lokke.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] homely: init at 0.15.3
Date: Mon, 22 Oct 2018 20:11:03 +0000
Message-ID: <48837.patch.c2acffffea96@nixpkgs.nixlore.dev>
In-Reply-To: <48837@nixpkgs.nixlore.dev>
References: <48837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48837/commits/c2acffffea96bbbdc774a1a5029b224f399d36cb
X-GitHub-Login: lokke-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added package meta

requested changes

homely: init at 0.15.3

Added package meta
---
 maintainers/maintainer-list.nix           |  5 ++++
 pkgs/applications/misc/homely/default.nix | 29 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/misc/homely/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 13fa3ba9151c..2e30efd35e89 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1819,6 +1819,11 @@
     github = "infinisil";
     name = "Silvan Mosberger";
   };
+  lokke = {
+    email = "lokke@lokke.me";
+    github = "lokke-me";
+    name = "Grischa Wende";
+  };
   ironpinguin = {
     email = "michele@catalano.de";
     github = "ironpinguin";
diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
new file mode 100644
index 000000000000..e1f56d84b7ab
--- /dev/null
+++ b/pkgs/applications/misc/homely/default.nix
@@ -0,0 +1,29 @@
+{
+  stdenv
+  ,pythonPackages
+}:
+
+pythonPackages.buildPythonApplication rec {
+  version = "0.15.3";
+  pname = "homely";
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "2aa7461b583660bf8d9ad776c184fa7a1272141a5c0faaf78a76bc3e8c39db6d";
+  };
+
+  buildInputs = with pythonPackages; [ attrs setuptools_scm ];
+  propagatedBuildInputs = with pythonPackages; [
+                        requests
+                        simplejson
+                        click
+                        pythondaemon
+    ];
+
+  meta = with stdenv.lib; {
+    description = "Dotfile management utility written in python";
+    license = licenses.mit;
+    homepage = https://homely.readthedocs.io;
+    maintainers = [ maintainers.lokke ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27175da249c3..a3e48ad79a37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17147,6 +17147,8 @@ with pkgs;
     gtk = gtk3;
   };
 
+  homely = callPackage ../applications/misc/homely {};
+
   howl = callPackage ../applications/editors/howl { };
 
   ht = callPackage ../applications/editors/ht { };
@@ -22760,4 +22762,6 @@ with pkgs;
   };
 
   tsung = callPackage ../applications/networking/tsung {};
+
+  homely = callPackage ../applications/misc/homely {};
 }
