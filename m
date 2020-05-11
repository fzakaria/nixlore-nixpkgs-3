From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airflow: fix gunicorn apth
Date: Mon, 11 May 2020 17:49:33 +0000
Message-ID: <87612.patch.b40d697b1e23@nixpkgs.nixlore.dev>
In-Reply-To: <87612@nixpkgs.nixlore.dev>
References: <87612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87612/commits/b40d697b1e23fe86b7c5fce2831c3e7612260ea5
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-airflow/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
index 4943a2e53f79..fcab520632c5 100644
--- a/pkgs/development/python-modules/apache-airflow/default.nix
+++ b/pkgs/development/python-modules/apache-airflow/default.nix
@@ -182,6 +182,12 @@ buildPythonPackage rec {
    # nosetests --cover-package=airflow
   '';
 
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:${gunicorn}/lib/${python.libPrefix}/site-packages:$(toPythonPath "$out")
+    done
+  '';
+
   meta = with lib; {
     description = "Programmatically author, schedule and monitor data pipelines";
     homepage = "http://airflow.apache.org/";
