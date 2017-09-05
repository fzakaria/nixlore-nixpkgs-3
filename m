From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages: whitey: init at 0.4
Date: Tue, 05 Sep 2017 11:35:05 +0000
Message-ID: <29017.patch.fea2cbdba231@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017/commits/fea2cbdba2314a5d3821255ec932570df8b776aa
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/whitey/default.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/video/whitey/default.nix

diff --git a/pkgs/applications/video/whitey/default.nix b/pkgs/applications/video/whitey/default.nix
new file mode 100644
index 000000000000..d58582a9431a
--- /dev/null
+++ b/pkgs/applications/video/whitey/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "whitey";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1fjas9a2xbhd5p95k82bl54y2f9qnrda4s7wb5igarkawbrcvi9m";
+  };
+
+  # no tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Command-line YouTube client";
+    homepage = "https://github.com/rjw57/yt";
+    longDescription = ''
+      yt is a command-line front-end to YouTube
+      which allows you to browse YouTube videos and play them
+      directly from the command-line
+    '';
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 530d60a4bb5c..cc7a12e875e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23782,6 +23782,8 @@ EOF
 
   wheel = callPackage ../development/python-modules/wheel { };
 
+  whitey = callPackage ../applications/video/whitey { };
+
   widgetsnbextension = callPackage ../development/python-modules/widgetsnbextension { };
 
 
