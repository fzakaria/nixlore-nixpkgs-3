From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.django_silk: fix build by adding gprof2dot dependency
Date: Sun, 02 Jun 2019 23:13:14 +0000
Message-ID: <62544.patch.bd89694ca327@nixpkgs.nixlore.dev>
In-Reply-To: <62544@nixpkgs.nixlore.dev>
References: <62544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62544/commits/bd89694ca327e86234d9945dc3116258b4a60914
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django_silk/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django_silk/default.nix b/pkgs/development/python-modules/django_silk/default.nix
index e8c44efdc409..7a579b3ac18e 100644
--- a/pkgs/development/python-modules/django_silk/default.nix
+++ b/pkgs/development/python-modules/django_silk/default.nix
@@ -12,6 +12,7 @@
 , pytz
 , pillow
 , mock
+, gprof2dot
 }:
 
 buildPythonPackage rec {
@@ -26,7 +27,11 @@ buildPythonPackage rec {
   doCheck = false;
 
   buildInputs = [ mock ];
-  propagatedBuildInputs = [ django pygments simplejson dateutil requests sqlparse jinja2 autopep8 pytz pillow ];
+  propagatedBuildInputs = [
+    django pygments simplejson dateutil requests
+    sqlparse jinja2 autopep8 pytz pillow gprof2dot
+  ];
+
 
   meta = with stdenv.lib; {
     description = "Silky smooth profiling for the Django Framework";
