From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] enable testing
Date: Fri, 14 Jul 2017 08:44:10 +0000
Message-ID: <27378.patch.25116cd05f20@nixpkgs.nixlore.dev>
In-Reply-To: <27378@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378/commits/25116cd05f20f8f2d41cabdfb53ba4ca1c34341c
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-extensions/default.nix         | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index 379208231b92..7bdc53e33a27 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, django, six }:
+{
+  stdenv, buildPythonPackage, fetchFromGitHub,
+  vobject, mock, tox, pytestcov, pytest-django, pytest, shortuuid, django
+}:
 
 buildPythonPackage rec {
   pname = "django-extensions";
@@ -12,9 +15,7 @@ buildPythonPackage rec {
     sha256 = "08rd9zswvjb9dixzyd3p3l3hw3wwhqkgyjvid65niybzjl1xdb5h";
   };
 
-  doCheck = false;
-
-  propagatedBuildInputs = [ django six ];
+  buildInputs = [ django vobject mock tox pytestcov pytest-django pytest shortuuid];
 
   meta = with stdenv.lib; {
     description = "A collection of custom extensions for the Django Framework";
