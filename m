From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix up throw messages for missing derivations, make them consistent.
Date: Thu, 12 Mar 2020 01:25:01 +0000
Message-ID: <82371.patch.c7b72f6d93a4@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371/commits/c7b72f6d93a42713e4f83c86bab6986e50d51bce
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Anderson <dave@natulte.net>
---
 pkgs/top-level/aliases.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9b751cb349e3..630f9d5cc405 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -96,8 +96,8 @@ mapAliases ({
   desktop_file_utils = desktop-file-utils; # added 2018-02-25
   devicemapper = lvm2; # added 2018-04-25
   digikam5 = digikam; # added 2017-02-18
-  django_1_8 = throw "django 1.8 is EOL and has been removed"; # added 2020-03-11
-  django_tagging_0_4_3 = throw "removed django_tagging_0_4_3, use django_tagging instead"; # added 2020-03-11
+  django_1_8 = throw "django_1_8 has been removed: EOL upstream and unpatches vulnerabilities"; # added 2020-03-11
+  django_tagging_0_4_3 = throw "django_tagging_0_4_3 has been removed, use django_tagging instead"; # added 2020-03-11
   dmtx = dmtx-utils; # added 2018-04-25
   docbook5_xsl = docbook_xsl_ns; # added 2018-04-25
   docbook_xml_xslt = docbook_xsl; # added 2018-04-25
@@ -170,7 +170,7 @@ mapAliases ({
   google-gflags = gflags; # added 2019-07-25
   googleAuthenticator = google-authenticator; # added 2016-10-16
   grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
-  graphite-web = throw "removed, unmaintained in nixpkgs"; # added 2020-03-11
+  graphite-web = throw "graphite-web has been removed: unmaintained in nixpkgs"; # added 2020-03-11
   gsettings_desktop_schemas = gsettings-desktop-schemas; # added 2018-02-25
   gst_plugins_bad = gst-plugins-bad;  # added 2017-02
   gst_plugins_base = gst-plugins-base;  # added 2017-02
@@ -513,7 +513,7 @@ mapAliases ({
   virtmanager = virt-manager; # added 2019-10-29
   virtmanager-qt = virt-manager-qt; # added 2019-10-29
   vorbisTools = vorbis-tools; # added 2016-01-26
-  waitress-django = throw "removed, use waitress instead"; # added 2020-03-11
+  waitress-django = throw "waitress-django has been removed, use waitress instead"; # added 2020-03-11
   webkit = webkitgtk; # added 2019-03-05
   webkitgtk24x-gtk3 = throw "webkitgtk24x-gtk3 has been removed because it's insecure. Please use webkitgtk."; # added 2019-12-05
   webkitgtk24x-gtk2 = throw "webkitgtk24x-gtk2 has been removed because it's insecure. Please use webkitgtk."; # added 2019-12-05
