From: "Hans-Harro Horn" <h.h.horn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] seahub: init 5.1.2
Date: Wed, 01 Jun 2016 15:06:56 +0000
Message-ID: <15900.patch.63a941e0fc61@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/63a941e0fc616c6a4ab5edb4040ee6a36cc9379b
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- seafile web frontend and python packages
---
 pkgs/servers/seafile/seahub.nix    | 32 ++++++++++++
 pkgs/top-level/all-packages.nix    |  1 +
 pkgs/top-level/python-packages.nix | 79 ++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/servers/seafile/seahub.nix

diff --git a/pkgs/servers/seafile/seahub.nix b/pkgs/servers/seafile/seahub.nix
new file mode 100644
index 000000000000..437dfdc7eaec
--- /dev/null
+++ b/pkgs/servers/seafile/seahub.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, python, pythonPackages, makeWrapper, seafile}:
+
+stdenv.mkDerivation rec {
+  version = "5.1.2";
+  name = "seafile-seahub-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/haiwen/seahub/archive/v${version}-server.tar.gz";
+    sha256 = "1k3y803p8fpnxqv6a90akcfb3b1brgli85p4pkvl87299k8gid83";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = with pythonPackages; [ dateutil memcached chardet six pillow django_1_8 django_compressor djangorestframework openpyxl pytz sqlite3 djblets django_statici18n django_jsonfield django_constance django_post_office django_picklefield flup gunicorn ] ++ [ seafile ];
+
+  installPhase = ''
+    cp -dr --no-preserve='ownership' . $out/
+    wrapProgram $out/manage.py \
+      --prefix PYTHONPATH : "$PYTHONPATH:$out/thirdpart:" \
+      --prefix PATH : "${python}/bin"
+  '';
+
+  meta = {
+    homepage = "https://github.com/haiwen/seahub";
+    description = "The web end of seafile server";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.hhhorn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6af2b84375b5..2adc4b01ccc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3267,6 +3267,7 @@ in
 
   seafile = callPackage ../servers/seafile { };
   libevhtp-seafile = callPackage ../servers/seafile/libevhtp.nix { };
+  seafile-seahub = callPackage ../servers/seafile/seahub.nix { };
 
   sec = callPackage ../tools/admin/sec { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47657b379f2c..8ecbba92fb40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9029,6 +9029,85 @@ in modules // {
     };
   });
 
+  django_statici18n = buildPythonPackage rec {
+    name = "django-statici18n-1.1.5";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/django-statici18n/${name}.tar.gz";
+      sha256 = "12w06cjzsps5hrbr2b893a72w7l2x6ynv7rmikg3b9lgv8ivbmzq";
+    };
+
+    propagatedBuildInputs = with self; [ django django_appconf ];
+
+    meta = {
+      description = "Helper for generating Javascript catalog to static files";
+      homepage = "https://github.com/zyegfryed/django-statici18n";
+    };
+  };
+
+  django_jsonfield = buildPythonPackage rec {
+    name = "jsonfield-1.0.3";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/j/jsonfield/${name}.tar.gz";
+      sha256 = "19x4lak0hg9c20r7mvf27w7i8r6i4sg2g0ypmlmp2665fnk76zvy";
+    };
+
+    propagatedBuildInputs = with self; [ django sqlite3 ];
+
+    meta = {
+      description = "A reusable Django field that allows you to store validated JSON in your model";
+      homepage = "https://github.com/bradjasper/django-jsonfield";
+    };
+  };
+
+  django_constance = buildPythonPackage rec {
+    name = "django-constance-1.1.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/django-constance/${name}.tar.gz";
+      sha256 = "0wh8dfp7jw3diw1bcc83h1n94dhi12s7y0gdj6774ck1fykzqzkv";
+    };
+
+    propagatedBuildInputs = with self; [ django ];
+
+    meta = {
+      description = "Django live settings with pluggable backends, including Redis";
+      homepage = "https://github.com/jazzband/django-constance";
+    };
+  };
+
+  django_post_office = buildPythonPackage rec {
+    name = "django-post_office-2.0.7";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/django-post_office/${name}.tar.gz";
+      sha256 = "00s824wvlv8j5gw2p9mqhzhjdpd7ailnblm6a2syhi5azsbaacjz";
+    };
+
+    propagatedBuildInputs = with self; [ django django_jsonfield ];
+
+    meta = {
+      description = "A Django app to monitor and send mail asynchronously";
+      homepage = "https://github.com/ui/django-post_office";
+    };
+  };
+
+  django_picklefield = buildPythonPackage rec {
+    name = "django-picklefield-0.3.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/django-picklefield/${name}.tar.gz";
+      sha256 = "1qlsbp3798ii68ny9zlz2ppkna00jf7i4hmjal3p8433gi18md7s";
+    };
+
+    propagatedBuildInputs = with self; [ django ];
+
+    meta = {
+      description = "Provides an implementation of a pickled object field";
+      homepage = "https://github.com/shrubberysoft/django-picklefield";
+    };
+  };
 
   djblets = buildPythonPackage rec {
     name = "Djblets-0.9";
