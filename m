From: "Grischa Wende" <lokke@lokke.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] homely: init at 0.15.3
Date: Mon, 22 Oct 2018 20:10:13 +0000
Message-ID: <48837.patch.161b7cc37cff@nixpkgs.nixlore.dev>
In-Reply-To: <48837@nixpkgs.nixlore.dev>
References: <48837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48837/commits/161b7cc37cffe9c45ca2d0402d56dcbc34736ac5
X-GitHub-Login: lokke-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added package meta
---
 maintainers/maintainer-list.nix           |  5 ++++
 pkgs/applications/misc/homely/default.nix | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 40 insertions(+)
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
index 000000000000..e367a1e04e49
--- /dev/null
+++ b/pkgs/applications/misc/homely/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+  ,pythonPackages
+}:
+
+pythonPackages.buildPythonPackage rec {
+  version = "0.15.3";
+  pname = "homely";
+
+  #preCheck = ''
+  #  # don't test bash builtins
+  #  rm testing/test_argcomplete.py
+  #'';
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "2aa7461b583660bf8d9ad776c184fa7a1272141a5c0faaf78a76bc3e8c39db6d";
+  };
+
+  #checkInputs = [ hypothesis ];
+  buildInputs = with pythonPackages; [ attrs setuptools_scm ];
+  propagatedBuildInputs = with pythonPackages; [ requests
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
index 07075bdefcd6..63da3cca2eb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22724,4 +22724,6 @@ with pkgs;
   };
 
   tsung = callPackage ../applications/networking/tsung {};
+
+  homely = callPackage ../applications/misc/homely {};
 }
