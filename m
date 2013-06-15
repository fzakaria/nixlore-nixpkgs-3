From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sup: add missing dependencies
Date: Sat, 15 Jun 2013 11:04:00 +0000
Message-ID: <630.patch.d166efdff5c6@nixpkgs.nixlore.dev>
In-Reply-To: <630@nixpkgs.nixlore.dev>
References: <630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/630/commits/d166efdff5c6be0974dd511e6feb22776480c7a5
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* rubygems `locale` and `text` were missing from the sup expression
---
 .../networking/mailreaders/sup/default.nix     | 18 ++++++++++--------
 pkgs/top-level/all-packages.nix                | 17 ++++++++++-------
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/sup/default.nix b/pkgs/applications/networking/mailreaders/sup/default.nix
index 8852e9491732..d71b0ed1e953 100644
--- a/pkgs/applications/networking/mailreaders/sup/default.nix
+++ b/pkgs/applications/networking/mailreaders/sup/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, ruby, rake, rubygems, makeWrapper, ncursesw_sup
 , xapian_full_alaveteli, gpgme, libiconvOrEmpty, rmail, mime_types, chronic
-, trollop, lockfile, gettext, iconv }:
+, trollop, lockfile, gettext, iconv, locale, text }:
 
 stdenv.mkDerivation {
   name = "sup-d21f027afcd6a4031de9619acd8dacbd2f2f4fd4";
@@ -32,16 +32,18 @@ stdenv.mkDerivation {
     export HOME=$TMP/home; mkdir -pv "$HOME"
 
     GEM_PATH="$GEM_PATH:$out/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${ncursesw_sup}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${xapian_full_alaveteli}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${gpgme}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${rmail}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${mime_types}/${ruby.gemPath}"
     GEM_PATH="$GEM_PATH:${chronic}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${trollop}/${ruby.gemPath}"
-    GEM_PATH="$GEM_PATH:${lockfile}/${ruby.gemPath}"
     GEM_PATH="$GEM_PATH:${gettext}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${gpgme}/${ruby.gemPath}"
     GEM_PATH="$GEM_PATH:${iconv}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${locale}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${lockfile}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${mime_types}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${ncursesw_sup}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${rmail}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${text}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${trollop}/${ruby.gemPath}"
+    GEM_PATH="$GEM_PATH:${xapian_full_alaveteli}/${ruby.gemPath}"
 
     # Don't install some dependencies -- we have already installed
     # the dependencies but gem doesn't acknowledge this
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 547f68436ad0..c62f05ab863b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7809,18 +7809,21 @@ let
   ruby_ncursesw_sup = callPackage ../development/libraries/ruby_ncursesw_sup { };
 
   sup = callPackage ../applications/networking/mailreaders/sup {
-    rake = rubyLibs.rake_10_0_4;
     ruby = ruby19;
-    xapian_full_alaveteli = rubyLibs.xapian_full_alaveteli_1_2_9_5;
+
+    chronic = rubyLibs.chronic;
+    gettext = rubyLibs.gettext;
     gpgme = ruby_gpgme;
+    iconv = rubyLibs.iconv;
+    locale = rubyLibs.locale;
+    lockfile = rubyLibs.lockfile;
+    mime_types = rubyLibs.mime_types;
     ncursesw_sup = ruby_ncursesw_sup;
+    rake = rubyLibs.rake_10_0_4;
     rmail = rubyLibs.rmail;
-    mime_types = rubyLibs.mime_types;
-    chronic = rubyLibs.chronic;
+    text = rubyLibs.text;
     trollop = rubyLibs.trollop;
-    lockfile = rubyLibs.lockfile;
-    gettext = rubyLibs.gettext;
-    iconv = rubyLibs.iconv;
+    xapian_full_alaveteli = rubyLibs.xapian_full_alaveteli_1_2_9_5;
   };
 
   msmtp = callPackage ../applications/networking/msmtp { };
