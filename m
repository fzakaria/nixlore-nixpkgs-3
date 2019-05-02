From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] pythonPackages.docx2txt: init at 0.7
Date: Thu, 02 May 2019 16:23:49 +0000
Message-ID: <60775.patch.0dbdc1980b36@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/0dbdc1980b36d142119511641701634e5f0bdac5
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docx2txt/default.nix         | 17 +++++++++++++++++
 pkgs/top-level/python-packages.nix              |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/docx2txt/default.nix

diff --git a/pkgs/development/python-modules/docx2txt/default.nix b/pkgs/development/python-modules/docx2txt/default.nix
new file mode 100644
index 000000000000..297327525ca9
--- /dev/null
+++ b/pkgs/development/python-modules/docx2txt/default.nix
@@ -0,0 +1,17 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "docx2txt";
+  version = "0.7";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03vzd774nhlnq4i41vqx647w19dr6989zrps70ldwzc2xgjn6lrk";
+  };
+
+  meta = with lib; {
+    description = "A pure python based utility to extract text and images from docx files";
+    license = licenses.mit;
+    homepage = https://github.com/ankushshah89/python-docx2txt;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1ca6714b291..8057db69bdfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -350,6 +350,8 @@ in {
 
   docrep = callPackage ../development/python-modules/docrep { };
 
+  docxtotxt = callPackage ../development/python-modules/docx2txt { };
+
   dominate = callPackage ../development/python-modules/dominate { };
 
   emcee = callPackage ../development/python-modules/emcee { };
