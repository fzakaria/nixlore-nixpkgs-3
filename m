From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] kde_telepathy: Upgrade to 0.8.1
Date: Sun, 22 Jun 2014 17:46:13 +0000
Message-ID: <3054.patch.11c9dcd5d47a@nixpkgs.nixlore.dev>
In-Reply-To: <3054@nixpkgs.nixlore.dev>
References: <3054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3054/commits/11c9dcd5d47ac9704c2fdfd6d8989d0c6007577c
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telepathy/kde/0.8.1.nix    | 15 +++++++++++++++
 .../instant-messengers/telepathy/kde/default.nix  | 12 +++++++-----
 .../instant-messengers/telepathy/kde/update.sh    |  4 ++--
 3 files changed, 24 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix b/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix
new file mode 100644
index 000000000000..d7fd28fca2e8
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix
@@ -0,0 +1,15 @@
+[
+{name="ktp-accounts-kcm";key="accounts_kcm";sha256="0zz6gwv0ikb6kbx975bibbjiy20hd4xlkshrbq7xrjxhryr75kki";}
+{name="ktp-approver";key="approver";sha256="0ljrs3yz4jsi9dm3d2a4chbvj98bqmia6khzx1bjd5v04hlix0i8";}
+{name="ktp-auth-handler";key="auth_handler";sha256="14lv1nk98nz00pcklmigiqyb2p2gfvc3nrnb3xwf6c1lla4fjsil";}
+{name="ktp-call-ui";key="call_ui";sha256="02dcac0kw4j5vf82m67h6zjhdvcbcz3hcw4wi3v4ghgq3xiyf3pa";}
+{name="ktp-common-internals";key="common_internals";sha256="16h9d8yjjf1yh8n9d89b2fqmr7xvmg3wqrfr194fc1cmsvqaq6ba";}
+{name="ktp-contact-list";key="contact_list";sha256="09cfc7zg9wx8nyi7gczq0z9k43k60dqx70i1xc8944npr5da4fsm";}
+{name="ktp-contact-runner";key="contact_runner";sha256="04m0zfff6535r62a1hczywizv2p9barh7br81a1ghqr5hp17g842";}
+{name="ktp-desktop-applets";key="desktop_applets";sha256="1k7qqkf73lbqhsplvlybcprw7mwiyjqhhw29rgc4ds61mnj5qsqw";}
+{name="ktp-filetransfer-handler";key="filetransfer_handler";sha256="06sk56dpzi3jk1xsdqv66bkd1s1xvd9ivpsg8ffijp7l7jxg8745";}
+{name="ktp-kded-integration-module";key="kded_integration_module";sha256="1vmvfcxd3mbhlwacy23p735ih8ry1iil03bii8g74lnfzx6qssf4";}
+{name="ktp-send-file";key="send_file";sha256="1gqrypw75728jxx3cf29ps63mpxl9p4paa2faj4374j3fphfax68";}
+{name="ktp-text-ui";key="text_ui";sha256="1hn6lw3k8wzpzv5g0h1cmpkjvl11cxwpkgpcxdaz5dpbzgaa1ldg";}
+{name="telepathy-logger-qt";key="telepathy_logger_qt";sha256="17bfkbxc7gfcspmjd5w6vn9a75f36qinj7illqafb7k0jqqz2nq6";}
+]
diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
index d41db2e44983..b0e733d73249 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
@@ -1,9 +1,10 @@
 { stdenv, fetchurl, fetchgit, telepathy_qt, kdelibs, kde_workspace, gettext, dbus_libs
-, pkgconfigUpstream , qt_gstreamer, telepathy_glib, telepathy_logger, qjson, flex, bison }:
+, pkgconfigUpstream , qt_gstreamer, telepathy_glib, telepathy_logger, qjson, flex, bison
+, farstream, kdepimlibs }:
 
 let
   pkgconfig = pkgconfigUpstream;
-  version = "0.5.3";
+  version = "0.8.1";
   manifest = import (./. + "/${version}.nix");
 
   overrides = {
@@ -12,12 +13,13 @@ let
     };
   };
 
-  extraBuildInputs = {
+  extraBuildInputs = rec {
     auth_handler = [ qjson ];
-    call_ui = [ qt_gstreamer telepathy_glib ];
+    call_ui = [ qt_gstreamer telepathy_glib farstream ];
     contact_applet = [ kde_workspace ];
     telepathy_logger_qt = [ telepathy_logger qt_gstreamer ];
     text_ui = [ ktp.telepathy_logger_qt qt_gstreamer telepathy_logger ];
+    common_internals = [ kdepimlibs telepathy_logger_qt ];
   };
 
   extraNativeBuildInputs = {
@@ -33,7 +35,7 @@ let
         name = "${name}-${version}";
 
         src = fetchurl {
-          url = "mirror://kde/unstable/kde-telepathy/${version}/src/${name}-${version}.tar.bz2";
+          url = "mirror://kde/stable/kde-telepathy/${version}/src/${name}-${version}.tar.bz2";
           inherit sha256;
         };
 
diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh b/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
index 199607047b80..25ceef1e002c 100755
--- a/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
@@ -5,7 +5,7 @@ usage() {
 }
 
 download() {
-  URL=ftp://ftp.kde.org/pub/kde/unstable/kde-telepathy/$1/src
+  URL=ftp://ftp.kde.org/pub/kde/stable/kde-telepathy/$1/src
   destdir=$2
   if test -n "$KDE_FULL_SESSION"; then
     kioclient copy $URL $destdir
@@ -35,4 +35,4 @@ for name in $packages; do
   key=${name#ktp-}
   echo "{name=\"${name}\";key=\"${key//-/_}\";sha256=\"${hash}\";}"
 done
-echo "]"
\ No newline at end of file
+echo "]"
