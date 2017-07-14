From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use propagatedBuildInputs
Date: Fri, 14 Jul 2017 08:44:11 +0000
Message-ID: <27378.patch.d903b4fb2323@nixpkgs.nixlore.dev>
In-Reply-To: <27378@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378/commits/d903b4fb23238f015dd8532153983b8f0223330f
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-extensions/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index 7bdc53e33a27..13f35d110c7a 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -1,6 +1,6 @@
-{
-  stdenv, buildPythonPackage, fetchFromGitHub,
-  vobject, mock, tox, pytestcov, pytest-django, pytest, shortuuid, django
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, vobject, mock, tox, pytestcov, pytest-django, pytest, shortuuid
+, django, six
 }:
 
 buildPythonPackage rec {
@@ -15,7 +15,9 @@ buildPythonPackage rec {
     sha256 = "08rd9zswvjb9dixzyd3p3l3hw3wwhqkgyjvid65niybzjl1xdb5h";
   };
 
-  buildInputs = [ django vobject mock tox pytestcov pytest-django pytest shortuuid];
+  buildInputs = [ vobject mock tox pytestcov pytest-django pytest shortuuid ];
+
+  propagatedBuildInputs = [ django six ];
 
   meta = with stdenv.lib; {
     description = "A collection of custom extensions for the Django Framework";
