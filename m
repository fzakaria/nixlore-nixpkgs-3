From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] pythonPackages canonical names for python-magic and google-api-python-client
Date: Sat, 28 Dec 2019 09:25:30 +0000
Message-ID: <76597.patch.49c7e2ec0133@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/49c7e2ec0133bad02a005ee08b36c431bf0378a6
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gcalcli/default.nix             |  2 +-
 pkgs/applications/networking/gmailieer/default.nix     |  2 +-
 .../networking/instant-messengers/blink/default.nix    |  2 +-
 pkgs/development/python-modules/alot/default.nix       |  4 ++--
 pkgs/development/python-modules/beancount/default.nix  |  8 ++++----
 pkgs/development/python-modules/eyed3/default.nix      |  4 ++--
 .../python-modules/fluidasserts/default.nix            |  4 ++--
 pkgs/development/python-modules/gdrivefs/default.nix   |  4 ++--
 pkgs/development/python-modules/goobook/default.nix    |  4 ++--
 .../python-modules/graphitepager/default.nix           |  4 ++--
 pkgs/development/python-modules/pushbullet/default.nix |  4 ++--
 pkgs/development/python-modules/pydrive/default.nix    |  4 ++--
 pkgs/development/python-modules/relatorio/default.nix  |  4 ++--
 pkgs/development/python-modules/thumbor/default.nix    |  4 ++--
 pkgs/development/python-modules/weboob/default.nix     |  4 ++--
 pkgs/servers/home-assistant/component-packages.nix     |  2 +-
 pkgs/servers/mautrix-telegram/default.nix              |  2 +-
 pkgs/tools/misc/diffoscope/default.nix                 |  2 +-
 pkgs/tools/networking/s3cmd/default.nix                |  2 +-
 pkgs/top-level/python-packages.nix                     | 10 +++++-----
 20 files changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
index 8381f182e5d3..0cd38f1a4363 100644
--- a/pkgs/applications/misc/gcalcli/default.nix
+++ b/pkgs/applications/misc/gcalcli/default.nix
@@ -21,7 +21,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [
     dateutil gflags httplib2 parsedatetime six vobject
-    google_api_python_client oauth2client uritemplate
+    google-api-python-client oauth2client uritemplate
     libnotify
   ] ++ lib.optional (!isPy3k) futures;
 
diff --git a/pkgs/applications/networking/gmailieer/default.nix b/pkgs/applications/networking/gmailieer/default.nix
index a20728e2199f..1f219aa2685f 100644
--- a/pkgs/applications/networking/gmailieer/default.nix
+++ b/pkgs/applications/networking/gmailieer/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [
     notmuch
     oauth2client
-    google_api_python_client
+    google-api-python-client
     tqdm
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
index b6e13fe403db..2f3caca7802a 100644
--- a/pkgs/applications/networking/instant-messengers/blink/default.nix
+++ b/pkgs/applications/networking/instant-messengers/blink/default.nix
@@ -22,7 +22,7 @@ mkDerivationWith pythonPackages.buildPythonApplication rec {
     cjson
     sipsimple
     twisted
-    google_api_python_client
+    google-api-python-client
   ];
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
index fa21b66e3ab9..96647aefa9ea 100644
--- a/pkgs/development/python-modules/alot/default.nix
+++ b/pkgs/development/python-modules/alot/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, buildPythonPackage, python, fetchFromGitHub, isPy3k
-, notmuch, urwid, urwidtrees, twisted, python_magic, configobj, mock, file, gpgme
+, notmuch, urwid, urwidtrees, twisted, python-magic, configobj, mock, file, gpgme
 , service-identity
 , gnupg ? null, sphinx, awk ? null, procps ? null, future ? null
 , withManpage ? false }:
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     urwid
     urwidtrees
     twisted
-    python_magic
+    python-magic
     configobj
     service-identity
     file
diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
index 60c651afab06..b73f84f8acba 100644
--- a/pkgs/development/python-modules/beancount/default.nix
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildPythonPackage, fetchPypi, isPy3k
 , beautifulsoup4, bottle, chardet, dateutil
-, google_api_python_client, lxml, oauth2client
-, ply, python_magic, pytest, requests }:
+, google-api-python-client, lxml, oauth2client
+, ply, python-magic, pytest, requests }:
 
 buildPythonPackage rec {
   version = "2.2.3";
@@ -22,11 +22,11 @@ buildPythonPackage rec {
     bottle
     chardet
     dateutil
-    google_api_python_client
+    google-api-python-client
     lxml
     oauth2client
     ply
-    python_magic
+    python-magic
     requests
     # pytest really is a runtime dependency
     # https://bitbucket.org/blais/beancount/commits/554e13057551951e113835196770847c788dd592
diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
index 8ac7b597a4cb..5c34a61466c8 100644
--- a/pkgs/development/python-modules/eyed3/default.nix
+++ b/pkgs/development/python-modules/eyed3/default.nix
@@ -8,7 +8,7 @@
 , isPyPy
 , six
 , pathlib
-, python_magic
+, python-magic
 , lib
 }:
 
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   # https://github.com/nicfit/eyeD3/blob/103198e265e3279384f35304e8218be6717c2976/Makefile#L97
   doCheck = false;
 
-  propagatedBuildInputs = [ six python_magic ] ++ lib.optional (pythonOlder "3.4") pathlib;
+  propagatedBuildInputs = [ six python-magic ] ++ lib.optional (pythonOlder "3.4") pathlib;
 
   postInstall = ''
     for prog in "$out/bin/"*; do
diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
index e4e8457e4846..cbddff62f0e4 100644
--- a/pkgs/development/python-modules/fluidasserts/default.nix
+++ b/pkgs/development/python-modules/fluidasserts/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     configobj
     defusedxml
     GitPython
-    google_api_python_client
+    google-api-python-client
     kubernetes
     ldap3
     mixpanel
@@ -68,7 +68,7 @@ buildPythonPackage rec {
     pyopenssl
     pypdf2
     pysmb
-    python_magic
+    python-magic
     pytz
     pywinrm
     requirements-detector
diff --git a/pkgs/development/python-modules/gdrivefs/default.nix b/pkgs/development/python-modules/gdrivefs/default.nix
index 0b2d0fbc91d1..b4c2a2d6e723 100644
--- a/pkgs/development/python-modules/gdrivefs/default.nix
+++ b/pkgs/development/python-modules/gdrivefs/default.nix
@@ -8,7 +8,7 @@
 , six
 , dateutil
 , fusepy
-, google_api_python_client
+, google-api-python-client
 }:
 
 buildPythonPackage rec {
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ gipc greenlet httplib2 six ];
-  propagatedBuildInputs = [ dateutil fusepy google_api_python_client ];
+  propagatedBuildInputs = [ dateutil fusepy google-api-python-client ];
 
   patchPhase = ''
     substituteInPlace gdrivefs/resources/requirements.txt \
diff --git a/pkgs/development/python-modules/goobook/default.nix b/pkgs/development/python-modules/goobook/default.nix
index a04bf6250e9e..dbf20a5f012b 100644
--- a/pkgs/development/python-modules/goobook/default.nix
+++ b/pkgs/development/python-modules/goobook/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi, isPy3k
-, google_api_python_client, simplejson, oauth2client, setuptools
+, google-api-python-client, simplejson, oauth2client, setuptools
 }:
 
 buildPythonPackage rec {
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    google_api_python_client simplejson oauth2client setuptools
+    google-api-python-client simplejson oauth2client setuptools
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/graphitepager/default.nix b/pkgs/development/python-modules/graphitepager/default.nix
index d2ab8d547fdb..8128d556848c 100644
--- a/pkgs/development/python-modules/graphitepager/default.nix
+++ b/pkgs/development/python-modules/graphitepager/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi
-, jinja2, markupsafe, pagerduty, pushbullet, python_magic, python-simple-hipchat
+, jinja2, markupsafe, pagerduty, pushbullet, python-magic, python-simple-hipchat
 , pyyaml, redis, requests, six, websocket_client, nose
 }:
 buildPythonPackage rec {
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    jinja2 markupsafe pagerduty pushbullet python_magic python-simple-hipchat
+    jinja2 markupsafe pagerduty pushbullet python-magic python-simple-hipchat
     pyyaml redis requests six websocket_client
   ];
 
diff --git a/pkgs/development/python-modules/pushbullet/default.nix b/pkgs/development/python-modules/pushbullet/default.nix
index 74c0f66b91eb..d9bcbe821a94 100644
--- a/pkgs/development/python-modules/pushbullet/default.nix
+++ b/pkgs/development/python-modules/pushbullet/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchPypi
-, requests, websocket_client, python_magic
+, requests, websocket_client, python-magic
 , pytest, mock }:
 
 buildPythonPackage rec {
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     sha256 = "aa9dc7bb46e083e3497d46241154f12944a8f540e29d150330ca94db0b453b8d";
   };
 
-  propagatedBuildInputs = [ requests websocket_client python_magic ];
+  propagatedBuildInputs = [ requests websocket_client python-magic ];
 
   checkInputs = [ pytest mock ];
 
diff --git a/pkgs/development/python-modules/pydrive/default.nix b/pkgs/development/python-modules/pydrive/default.nix
index aa0515323e29..5d1fc187c9f5 100644
--- a/pkgs/development/python-modules/pydrive/default.nix
+++ b/pkgs/development/python-modules/pydrive/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, google_api_python_client
+, google-api-python-client
 , oauth2client
 , pyyaml
 }:
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    google_api_python_client
+    google-api-python-client
     oauth2client
     pyyaml
   ];
diff --git a/pkgs/development/python-modules/relatorio/default.nix b/pkgs/development/python-modules/relatorio/default.nix
index 13a41d14f029..3a0c131692e2 100644
--- a/pkgs/development/python-modules/relatorio/default.nix
+++ b/pkgs/development/python-modules/relatorio/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage, genshi, lxml, python_magic }:
+{ lib, fetchPypi, buildPythonPackage, genshi, lxml, python-magic }:
 
 buildPythonPackage rec {
   pname = "relatorio";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     genshi
     lxml
-    python_magic
+    python-magic
   ];
   meta = {
     homepage = http://relatorio.tryton.org/;
diff --git a/pkgs/development/python-modules/thumbor/default.nix b/pkgs/development/python-modules/thumbor/default.nix
index 6f2d0de9accd..771d49e827c2 100644
--- a/pkgs/development/python-modules/thumbor/default.nix
+++ b/pkgs/development/python-modules/thumbor/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage, python, tornado, pycrypto, pycurl, pytz
-, pillow, derpconf, python_magic, libthumbor, webcolors
+, pillow, derpconf, python-magic, libthumbor, webcolors
 , piexif, futures, statsd, thumborPexif, fetchFromGitHub, isPy3k, lib
 , mock, raven, nose, yanc, remotecv, pyssim, cairosvg, preggy, opencv3
 , pkgs, coreutils, substituteAll
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     pytz
     pillow
     derpconf
-    python_magic
+    python-magic
     libthumbor
     opencv3
     webcolors
diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
index d0a5d6116f8e..5e99012980a7 100644
--- a/pkgs/development/python-modules/weboob/default.nix
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -5,7 +5,7 @@
 , futures
 , gdata
 , gnupg
-, google_api_python_client
+, google-api-python-client
 , html2text
 , libyaml
 , lxml
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     feedparser
     gdata
     gnupg
-    google_api_python_client
+    google-api-python-client
     html2text
     libyaml
     lxml
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 492d5a0b0dc5..cfe245cd6363 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -271,7 +271,7 @@
     "gntp" = ps: with ps; [  ];
     "goalfeed" = ps: with ps; [  ];
     "gogogate2" = ps: with ps; [  ];
-    "google" = ps: with ps; [ google_api_python_client httplib2 oauth2client ];
+    "google" = ps: with ps; [ google-api-python-client httplib2 oauth2client ];
     "google_assistant" = ps: with ps; [ aiohttp-cors ];
     "google_cloud" = ps: with ps; [ google_cloud_texttospeech ];
     "google_domains" = ps: with ps; [  ];
diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index e27e8bef6e8c..27bb2d81621f 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     CommonMark
     ruamel_yaml
     future-fstrings
-    python_magic
+    python-magic
     telethon
     telethon-session-sqlalchemy
     pillow
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index b64c527a6b99..4dae62c3c378 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
   #
   # Still missing these tools: abootimg docx2txt dumpxsb enjarify js-beautify lipo oggDump otool procyon-decompiler Rscript wasm2wat zipnode
   # Also these libraries: python3-guestfs
-  pythonPath = with python3Packages; [ debian libarchive-c python_magic tlsh rpm pyxattr ] ++ [
+  pythonPath = with python3Packages; [ debian libarchive-c python-magic tlsh rpm pyxattr ] ++ [
       acl binutils-unwrapped bzip2 cdrkit colordiff coreutils cpio db diffutils
       dtc e2fsprogs file findutils fontforge-fonttools gettext gnutar gzip
       libarchive libcaca lz4 pgpdump progressbar33 sng sqlite squashfsTools unzip xxd xz
diff --git a/pkgs/tools/networking/s3cmd/default.nix b/pkgs/tools/networking/s3cmd/default.nix
index 875afcb962bb..94130790d9ce 100644
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ b/pkgs/tools/networking/s3cmd/default.nix
@@ -11,7 +11,7 @@ python2Packages.buildPythonApplication rec {
     sha256 = "0ninw830309cxga99gjnfghpkywf9kd6yz4wqsq85zni1dv39cdk";
   };
 
-  propagatedBuildInputs = with python2Packages; [ python_magic dateutil ];
+  propagatedBuildInputs = with python2Packages; [ python-magic dateutil ];
 
   meta = with stdenv.lib; {
     homepage = http://s3tools.org/;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69599a1795de..1156368dbe39 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3509,11 +3509,11 @@ in {
 
   google_api_core = callPackage ../development/python-modules/google_api_core { };
 
-  google_api_python_client = let
-    google_api_python_client = callPackage ../development/python-modules/google_api_python_client { };
-  in if isPy3k then google_api_python_client else
+  google-api-python-client = let
+    google-api-python-client = callPackage ../development/python-modules/google-api-python-client { };
+  in if isPy3k then google-api-python-client else
     # Python 2.7 support was deprecated but is still needed by weboob and duplicity
-    google_api_python_client.overridePythonAttrs (old: rec {
+    google-api-python-client.overridePythonAttrs (old: rec {
       version = "1.7.6";
       src = old.src.override {
         inherit version;
@@ -3921,7 +3921,7 @@ in {
 
   py_scrypt = callPackage ../development/python-modules/py_scrypt { };
 
-  python_magic = callPackage ../development/python-modules/python_magic { };
+  python-magic = callPackage ../development/python-modules/python-magic { };
 
   magic = callPackage ../development/python-modules/magic { };
 
