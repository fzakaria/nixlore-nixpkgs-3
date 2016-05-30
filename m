From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-flash: init -> 1.8 (plus dependency django 1.3.7)
Date: Mon, 30 May 2016 12:34:18 +0000
Message-ID: <15831.patch.0fa9267fc712@nixpkgs.nixlore.dev>
In-Reply-To: <15831@nixpkgs.nixlore.dev>
References: <15831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15831/commits/0fa9267fc7127c9fd73f31b8a0215513476ee76a
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 361bb598b238..a7833df7d558 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8647,6 +8647,29 @@ in modules // {
     };
   };
 
+  django_1_3 = buildPythonPackage rec {
+    name = "Django-${version}";
+    version = "1.3.7";
+
+    src = pkgs.fetchurl {
+      url = "http://www.djangoproject.com/m/releases/1.3/${name}.tar.gz";
+      sha256 = "12pv8y2x3fhrcrjayfm6z40r57iwchfi5r19ajs8q8z78i3z8l7f";
+    };
+
+    # too complicated to setup
+    doCheck = false;
+
+    # patch only $out/bin to avoid problems with starter templates (see #3134)
+    postFixup = ''
+      wrapPythonProgramsIn $out/bin "$out $pythonPath"
+    '';
+
+    meta = {
+      description = "A high-level Python Web framework";
+      homepage = https://www.djangoproject.com/;
+    };
+  };
+
   django_appconf = buildPythonPackage rec {
     name = "django-appconf-${version}";
     version = "1.0.1";
@@ -8794,6 +8817,24 @@ in modules // {
     };
   };
 
+  django_flash = buildPythonPackage rec {
+    name = "django-flash-${version}";
+    version = "1.8";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/d/django-flash/${name}.tar.gz";
+      sha256 = "00icqy4y0h0jqp98rzfg8sc47zinwj9rwnjnm38jdy1bllpn4yrf";
+    };
+
+    propagatedBuildInputs = with self; [ django_1_3 pysqlite ];
+
+    meta = {
+      description = "Django extension which provides support for Rails-like flash messages";
+      homepage = https://github.com/danielfm/django-flash;
+      license = licenses.bsd3;
+    };
+  };
+
   django_hijack = buildPythonPackage rec {
     name = "django-hijack-${version}";
     version = "2.0.7";
