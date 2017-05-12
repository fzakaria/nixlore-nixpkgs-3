From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] pythonPackages.taiga-back: init at 3.1.0
Date: Fri, 12 May 2017 19:03:10 +0000
Message-ID: <25744.patch.e23de57f27e7@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/e23de57f27e70b842c95153e98eacaf0c530dc00
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../taiga-back/create-back-setup-py-patch.sh  |  4 +
 .../python-modules/taiga-back/default.nix     | 86 ++++++++++++++++
 .../taiga-back/taiga-back-setup-py.patch      | 98 +++++++++++++++++++
 .../taiga-back/taiga-back-setup.py            | 95 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 285 insertions(+)
 create mode 100755 pkgs/development/python-modules/taiga-back/create-back-setup-py-patch.sh
 create mode 100644 pkgs/development/python-modules/taiga-back/default.nix
 create mode 100644 pkgs/development/python-modules/taiga-back/taiga-back-setup-py.patch
 create mode 100644 pkgs/development/python-modules/taiga-back/taiga-back-setup.py

diff --git a/pkgs/development/python-modules/taiga-back/create-back-setup-py-patch.sh b/pkgs/development/python-modules/taiga-back/create-back-setup-py-patch.sh
new file mode 100755
index 000000000000..5214e28d7eba
--- /dev/null
+++ b/pkgs/development/python-modules/taiga-back/create-back-setup-py-patch.sh
@@ -0,0 +1,4 @@
+echo "--- a/setup.py" > taiga-back-setup-py.patch
+echo "+++ b/setup.py" >> taiga-back-setup-py.patch
+echo "@@ -0,0 +1,$(cat taiga-back-setup.py | wc -l) @@" >> taiga-back-setup-py.patch
+cat taiga-back-setup.py| sed 's/^/+/g' >> taiga-back-setup-py.patch
diff --git a/pkgs/development/python-modules/taiga-back/default.nix b/pkgs/development/python-modules/taiga-back/default.nix
new file mode 100644
index 000000000000..d1fab83e7039
--- /dev/null
+++ b/pkgs/development/python-modules/taiga-back/default.nix
@@ -0,0 +1,86 @@
+{ stdenv, fetchFromGitHub, pkgs, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "taiga-back";
+  version = "3.1.0";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "taigaio";
+    repo = "taiga-back";
+    rev = "${version}";
+    sha256 = "13kdh69lzz81076wp7vddaxwq08vkl6abjp63pa7szdh5bgrqsr3";
+  };
+
+# all python dependencies taken from requirements.txt
+# TODO are all of these (explicitly) required ?
+  propagatedBuildInputs = with python3Packages; [
+    pkgs.gettext
+    amqp
+    asana    
+    bleach
+    cairosvg
+    celery
+    cryptography
+    cssutils
+    dateutil
+    diff-match-patch
+    django
+    django-ipware
+    django-jinja
+    django-pglocks
+    django-picklefield
+    django-sampledatahelper
+    django-sites
+    django-sr
+    djmail
+    easy-thumbnails
+    fn
+    gunicorn
+    html5lib
+    jinja2
+    lxml
+    markdown
+    netaddr
+    pillow
+    premailer
+    psd-tools
+    psycopg2
+    pygments
+    pyjwkest
+    pyjwt
+    python_magic
+    pytz
+    raven
+    redis
+    requests
+    requests_oauthlib
+    serpy
+    six
+    unidecode
+    webcolors
+  ];
+
+  patches = [
+    ./taiga-back-setup-py.patch
+  ];
+
+  postPatch = ''
+    sed -i 's/html5lib.serializer.htmlserializer/html5lib.serializer/' taiga/mdrender/service.py
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/bin/manage.py
+
+    #HACK wrapper breaks django manage.py
+    sed -i "$out/bin/.manage.py-wrapped" -e '
+      0,/sys.argv\[0\].*;/s/sys.argv\[0\][^;]*;//
+    '
+  '';
+
+  meta = {
+    description = "Project management web application with scrum in mind! Built on top of Django and AngularJS (Backend Code)";
+    inherit (src.meta) homepage;
+    license = stdenv.lib.licenses.agpl3;
+  };
+}
diff --git a/pkgs/development/python-modules/taiga-back/taiga-back-setup-py.patch b/pkgs/development/python-modules/taiga-back/taiga-back-setup-py.patch
new file mode 100644
index 000000000000..dec686b90f74
--- /dev/null
+++ b/pkgs/development/python-modules/taiga-back/taiga-back-setup-py.patch
@@ -0,0 +1,98 @@
+--- a/setup.py
++++ b/setup.py
+@@ -0,0 +1,95 @@
++#!/usr/bin/env python
++# -*- coding: utf-8 -*-
++
++from setuptools import setup, find_packages
++
++setup(
++    name = 'taiga-back',
++    version = '3.1.0',
++    description = 'Project management web application with scrum in mind',
++    long_description = '',
++    keywords = 'taiga',
++    author = 'taiga.io',
++    author_email = 'support@taiga.io',
++    url = 'https://taiga.io',
++    license = 'AGPL',
++    include_package_data = True,
++    packages = find_packages('.'),
++    # TODO are these required to be this explicit ? oO
++    package_data = {
++        '': [
++            '*.png',
++            '*.jinja',
++            '*.json',
++            '*.po',
++            '*.txt',
++            'base/static/emails/*.png',
++            'base/static/img/emojis/*.png',
++            'base/templates/emails/*.jinja',
++            'export_import/templates/emails/*.jinja',
++            'feedback/templates/emails/*.jinja',
++            'importers/templates/emails/*.jinja',
++            'projects/contact/templates/emails/*.jinja',
++            'projects/fixtures/*.json',
++            'projects/history/templates/emails/includes/*.jinja',
++            'projects/management/commands/sample_data/*.txt',
++            'projects/notifications/templates/emails/epics/*.jinja',
++            'projects/notifications/templates/emails/issues/*.jinja',
++            'projects/notifications/templates/emails/milestones/*.jinja',
++            'projects/notifications/templates/emails/tasks/*.jinja',
++            'projects/notifications/templates/emails/userstories/*.jinja',
++            'projects/notifications/templates/emails/wiki/*.jinja',
++            'projects/templates/emails/*.jinja',
++            'users/fixtures/*.json',
++            'users/static/img/*.png',
++            'users/templates/emails/*.jinja',
++        ],
++    },
++    scripts = ['manage.py'],
++    install_requires=[
++        'amqp',
++        'asana',
++        'bleach',
++        'cairosvg',
++        'celery',
++        'cryptography',
++        'cssutils',
++        'diff-match-patch',
++        'django',
++        'django-ipware',
++        'django-jinja',
++        'django-pglocks',
++        'django-picklefield',
++        'django-sampledatahelper',
++        'django-sites',
++        'django-sr',
++        'djmail',
++        'easy-thumbnails',
++        'fn',
++        'gunicorn',
++        'html5lib',
++        'jinja2',
++        'lxml',
++        'Markdown',
++        'netaddr',
++        'pillow',
++        'premailer',
++        'psd-tools',
++        'psycopg2',
++        'pygments',
++        'pyjwkest',
++        'pyjwt',
++        'python-dateutil',
++        'python-magic',
++        'pytz',
++        'raven',
++        'redis',
++        'requests',
++        'requests-oauthlib',
++        'serpy',
++        'six',
++        'unidecode',
++        'webcolors', 
++    ],
++    setup_requires = [],
++)
diff --git a/pkgs/development/python-modules/taiga-back/taiga-back-setup.py b/pkgs/development/python-modules/taiga-back/taiga-back-setup.py
new file mode 100644
index 000000000000..0aa581074d51
--- /dev/null
+++ b/pkgs/development/python-modules/taiga-back/taiga-back-setup.py
@@ -0,0 +1,95 @@
+#!/usr/bin/env python
+# -*- coding: utf-8 -*-
+
+from setuptools import setup, find_packages
+
+setup(
+    name = 'taiga-back',
+    version = '3.1.0',
+    description = 'Project management web application with scrum in mind',
+    long_description = '',
+    keywords = 'taiga',
+    author = 'taiga.io',
+    author_email = 'support@taiga.io',
+    url = 'https://taiga.io',
+    license = 'AGPL',
+    include_package_data = True,
+    packages = find_packages('.'),
+    # TODO are these required to be this explicit ? oO
+    package_data = {
+        '': [
+            '*.png',
+            '*.jinja',
+            '*.json',
+            '*.po',
+            '*.txt',
+            'base/static/emails/*.png',
+            'base/static/img/emojis/*.png',
+            'base/templates/emails/*.jinja',
+            'export_import/templates/emails/*.jinja',
+            'feedback/templates/emails/*.jinja',
+            'importers/templates/emails/*.jinja',
+            'projects/contact/templates/emails/*.jinja',
+            'projects/fixtures/*.json',
+            'projects/history/templates/emails/includes/*.jinja',
+            'projects/management/commands/sample_data/*.txt',
+            'projects/notifications/templates/emails/epics/*.jinja',
+            'projects/notifications/templates/emails/issues/*.jinja',
+            'projects/notifications/templates/emails/milestones/*.jinja',
+            'projects/notifications/templates/emails/tasks/*.jinja',
+            'projects/notifications/templates/emails/userstories/*.jinja',
+            'projects/notifications/templates/emails/wiki/*.jinja',
+            'projects/templates/emails/*.jinja',
+            'users/fixtures/*.json',
+            'users/static/img/*.png',
+            'users/templates/emails/*.jinja',
+        ],
+    },
+    scripts = ['manage.py'],
+    install_requires=[
+        'amqp',
+        'asana',
+        'bleach',
+        'cairosvg',
+        'celery',
+        'cryptography',
+        'cssutils',
+        'diff-match-patch',
+        'django',
+        'django-ipware',
+        'django-jinja',
+        'django-pglocks',
+        'django-picklefield',
+        'django-sampledatahelper',
+        'django-sites',
+        'django-sr',
+        'djmail',
+        'easy-thumbnails',
+        'fn',
+        'gunicorn',
+        'html5lib',
+        'jinja2',
+        'lxml',
+        'Markdown',
+        'netaddr',
+        'pillow',
+        'premailer',
+        'psd-tools',
+        'psycopg2',
+        'pygments',
+        'pyjwkest',
+        'pyjwt',
+        'python-dateutil',
+        'python-magic',
+        'pytz',
+        'raven',
+        'redis',
+        'requests',
+        'requests-oauthlib',
+        'serpy',
+        'six',
+        'unidecode',
+        'webcolors', 
+    ],
+    setup_requires = [],
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e7fcb25aa5f..06c9b3cba828 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -24759,6 +24759,8 @@ in {
 
   };
 
+  taiga-back = callPackage ../development/python-modules/taiga-back { };
+
   targetcli_fb = buildPythonPackage rec {
     version = "2.1.fb33";
     name = "targetcli-fb-${version}";
