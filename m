From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python.pkgs.click: rebase fix-paths.patch
Date: Sun, 04 Nov 2018 10:44:57 +0000
Message-ID: <49741.patch.fb66841e9a47@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741/commits/fb66841e9a471c9c18bc7fcd8c07f887b8e64e62
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click/fix-paths.patch      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/click/fix-paths.patch b/pkgs/development/python-modules/click/fix-paths.patch
index 04719871b76c..b44a08e591e8 100644
--- a/pkgs/development/python-modules/click/fix-paths.patch
+++ b/pkgs/development/python-modules/click/fix-paths.patch
@@ -1,11 +1,13 @@
---- a/click/_unicodefun.py	2018-06-11 15:08:59.369358278 +0200
-+++ b/click/_unicodefun.py	2018-06-11 15:09:09.342325998 +0200
-@@ -60,7 +60,7 @@
-     extra = ''
+diff --git a/click/_unicodefun.py b/click/_unicodefun.py
+index 620edff..85a3c98 100644
+--- a/click/_unicodefun.py
++++ b/click/_unicodefun.py
+@@ -63,7 +63,7 @@ def _verify_python3_env():
      if os.name == 'posix':
          import subprocess
--        rv = subprocess.Popen(['locale', '-a'], stdout=subprocess.PIPE,
-+        rv = subprocess.Popen(['@locale@', '-a'], stdout=subprocess.PIPE,
-                               stderr=subprocess.PIPE).communicate()[0]
-         good_locales = set()
-         has_c_utf8 = False
+         try:
+-            rv = subprocess.Popen(['locale', '-a'], stdout=subprocess.PIPE,
++            rv = subprocess.Popen(['@locale@', '-a'], stdout=subprocess.PIPE,
+                                   stderr=subprocess.PIPE).communicate()[0]
+         except OSError:
+             rv = b''
