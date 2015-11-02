From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_pythonPackages.vobject:_0.8.1d_=E2=86=92_0.8.3?=
Date: Mon, 02 Nov 2015 08:52:36 +0000
Message-ID: <10789.patch.738ad12c2504@nixpkgs.nixlore.dev>
In-Reply-To: <10789@nixpkgs.nixlore.dev>
References: <10789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10789/commits/738ad12c2504a1b29a55aad0f967f48f0e8eaf4f
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 41 ++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c9a6698f1d..4e0175564000 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13000,28 +13000,49 @@ let
 
 
   vobject = buildPythonPackage rec {
-    version = "0.8.1d";
+
+    # vobject has strict dependency on dateutil == 2.4.0
+    dateutil-2-4-0 = buildPythonPackage (rec {
+      name = "dateutil-${version}";
+      version = "2.4.0";
+
+      src = pkgs.fetchurl {
+        url = "http://pypi.python.org/packages/source/p/python-dateutil/python-${name}.tar.gz";
+        sha256 = "05zl366hq01h54py62z19bnd63mb1qwz6ra79y54gwbywhyg77a3";
+      };
+
+      propagatedBuildInputs = with self; [ self.six ];
+
+      meta = {
+        description = "Powerful extensions to the standard datetime module";
+        homepage = http://pypi.python.org/pypi/python-dateutil;
+        license = "BSD-style";
+      };
+    });
+
+    version = "0.8.3";
     name = "vobject-${version}";
 
     src = pkgs.fetchFromGitHub {
-      owner = "adieu";
+      owner = "tBaxter";
       repo = "vobject";
-      sha256 = "04fz8g9i9pvrksbpzmp2ci8z34gwjdr7j0f0cxr60v5sdv6v88l9";
-      rev = "ef870dfbb7642756d6b691ebf9f52285ec9e504f";
+      sha256 = "13ybchmkhkjwxgcvdb5jxar7fg4hklnkn8chs3ddjdy1gh6fpcyb";
+      rev = "${version}";
     };
 
-    disabled = isPy3k || isPyPy;
+    disabled = isPyPy;
 
-    propagatedBuildInputs = with self; [ dateutil ];
+    propagatedBuildInputs = [ dateutil-2-4-0 ];
 
-    patchPhase = ''
-      # fails due to hash randomization
-      sed -i 's/RRULE:FREQ=MONTHLY;BYMONTHDAY=-1,-5/RRULE:FREQ=MONTHLY;BYMONTHDAY=.../' test_vobject.py
+    # This is from .travis.yml. I reported an issue regarding the default
+    # checkPhase failure: https://github.com/tBaxter/vobject/issues/13
+    checkPhase = ''
+      ${python}/bin/${python.executable} tests.py
     '';
 
     meta = {
       description = "Module for reading vCard and vCalendar files";
-      homepage = https://github.com/adieu/vobject/;
+      homepage = https://github.com/tBaxter/vobject/;
       license = licenses.asl20;
       maintainers = with maintainers; [ DamienCassou ];
     };
