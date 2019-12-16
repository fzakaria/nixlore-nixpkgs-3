From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mailman-hyperkitty: update from version 1.2.2 to 1.3.1
Date: Mon, 16 Dec 2019 18:24:16 +0000
Message-ID: <75782.patch.f6c845c8d9cf@nixpkgs.nixlore.dev>
In-Reply-To: <75782@nixpkgs.nixlore.dev>
References: <75782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75782/commits/f6c845c8d9cfb54562780c679c1d146f411e5ce8
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/hyperkitty.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index 8f060da34461..f2b80e885fc8 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -1,25 +1,25 @@
-{ stdenv, buildPythonPackage, fetchPypi, coverage, mock
+{ stdenv, buildPythonPackage, fetchPypi, coverage, mock, flufl_lock
 , robot-detection, django_extensions, rjsmin, cssmin, django-mailman3
 , django-haystack, lockfile, networkx, dateutil, defusedxml
 , django-paintstore, djangorestframework, django, django-q
-, django_compressor, beautifulsoup4, six, psycopg2, whoosh
+, django_compressor, beautifulsoup4, six, psycopg2, whoosh, isort
 }:
 
 buildPythonPackage rec {
   pname = "HyperKitty";
-  version = "1.2.2";
+  version = "1.3.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1z2zswlml6nppxhzw9a4nrj7i5wsxd29s3q78ka1rwr5m5n7s1rz";
+    sha256 = "0agqd3hicygq7jixf6n54d5ljdlbif514hv3j7jq8hsfr9lpnay6";
   };
 
   buildInputs = [ coverage mock ];
   propagatedBuildInputs = [
     robot-detection django_extensions rjsmin cssmin django-mailman3
     django-haystack lockfile networkx dateutil defusedxml
-    django-paintstore djangorestframework django django-q
-    django_compressor beautifulsoup4 six psycopg2 whoosh
+    django-paintstore djangorestframework django django-q flufl_lock
+    django_compressor beautifulsoup4 six psycopg2 whoosh isort
   ];
 
   checkPhase = ''
