From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] pythonPackages.taiga-back: fix django(1.10)-dependency
Date: Fri, 12 May 2017 19:03:16 +0000
Message-ID: <25744.patch.1769ef3d3b6a@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/1769ef3d3b6a4e746f97db73b6e039f0afec681a
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/taiga-back/default.nix     | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/taiga-back/default.nix b/pkgs/development/python-modules/taiga-back/default.nix
index d1fab83e7039..0beeac3e727a 100644
--- a/pkgs/development/python-modules/taiga-back/default.nix
+++ b/pkgs/development/python-modules/taiga-back/default.nix
@@ -12,8 +12,6 @@ python3Packages.buildPythonApplication rec {
     sha256 = "13kdh69lzz81076wp7vddaxwq08vkl6abjp63pa7szdh5bgrqsr3";
   };
 
-# all python dependencies taken from requirements.txt
-# TODO are all of these (explicitly) required ?
   propagatedBuildInputs = with python3Packages; [
     pkgs.gettext
     amqp
@@ -25,16 +23,16 @@ python3Packages.buildPythonApplication rec {
     cssutils
     dateutil
     diff-match-patch
-    django
-    django-ipware
-    django-jinja
-    django-pglocks
+    django_1_10
+    (django-ipware.override { django = django_1_10; })
+    (django-jinja.override { django = django_1_10; })
+    (django-pglocks.override { django = django_1_10; })
     django-picklefield
-    django-sampledatahelper
-    django-sites
-    django-sr
-    djmail
-    easy-thumbnails
+    (django-sampledatahelper.override { django = django_1_10; })
+    (django-sites.override { django = django_1_10; })
+    (django-sr.override { django = django_1_10; })
+    (djmail.override { django = django_1_10; })
+    (easy-thumbnails.override { django = django_1_10; })
     fn
     gunicorn
     html5lib
