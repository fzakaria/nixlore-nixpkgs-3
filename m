From: "Grischa Wende" <lokke@lokke.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homely: init at 0.15.3
Date: Wed, 24 Oct 2018 17:02:36 +0000
Message-ID: <49054.patch.05335703fcfd@nixpkgs.nixlore.dev>
In-Reply-To: <49054@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054/commits/05335703fcfdf5b8c32a089a4ccc668298ae0bac
X-GitHub-Login: lokke-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  5 +++++
 pkgs/applications/misc/homely/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/misc/homely/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f339c93ef0b8..52cfcb01d3b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1859,6 +1859,11 @@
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
index 000000000000..5782d007417d
--- /dev/null
+++ b/pkgs/applications/misc/homely/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, pythonPackages }:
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
+    requests
+    simplejson
+    click
+    pythondaemon
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Dotfile management utility written in python";
+    license = licenses.mit;
+    homepage = https://homely.readthedocs.io;
+    maintainers = [ maintainers.lokke ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e60dbf8837a..ff46c5022dab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17273,6 +17273,8 @@ with pkgs;
 
   hovercraft = python3Packages.callPackage ../applications/misc/hovercraft { };
 
+  homely = callPackage ../applications/misc/homely {};
+
   howl = callPackage ../applications/editors/howl { };
 
   ht = callPackage ../applications/editors/ht { };
