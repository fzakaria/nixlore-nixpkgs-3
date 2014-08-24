From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] redmine: generate_nix_requirements.rb needs an existing home
Date: Sun, 24 Aug 2014 23:39:58 +0000
Message-ID: <3774.patch.c319c94121ab@nixpkgs.nixlore.dev>
In-Reply-To: <3774@nixpkgs.nixlore.dev>
References: <3774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3774/commits/c319c94121abf967b17e1fc3277927009b552c90
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/redmine/Gemfile.lock   | 12 +++++-----
 .../version-management/redmine/Gemfile.nix    | 24 +++++++++----------
 .../version-management/redmine/bootstrap.nix  |  5 ++--
 3 files changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
index 9856d2fab6fa..7d83583c019d 100644
--- a/pkgs/applications/version-management/redmine/Gemfile.lock
+++ b/pkgs/applications/version-management/redmine/Gemfile.lock
@@ -38,12 +38,12 @@ GEM
       rack (>= 1.0.0)
       rack-test (>= 0.5.4)
       xpath (~> 2.0)
-    childprocess (0.5.3)
+    childprocess (0.5.5)
       ffi (~> 1.0, >= 1.0.11)
     coderay (1.1.0)
     erubis (2.7.0)
     fastercsv (1.5.5)
-    ffi (1.9.3)
+    ffi (1.9.5)
     hike (1.2.3)
     i18n (0.6.11)
     journey (1.0.4)
@@ -97,11 +97,11 @@ GEM
     rmagick (2.13.3)
     ruby-openid (2.3.0)
     rubyzip (1.1.6)
-    selenium-webdriver (2.42.0)
-      childprocess (>= 0.5.0)
+    selenium-webdriver (2.43.0)
+      childprocess (~> 0.5)
       multi_json (~> 1.0)
       rubyzip (~> 1.0)
-      websocket (~> 1.0.4)
+      websocket (~> 1.0)
     shoulda (3.3.2)
       shoulda-context (~> 1.0.1)
       shoulda-matchers (~> 1.4.1)
@@ -119,7 +119,7 @@ GEM
       polyglot
       polyglot (>= 0.3.1)
     tzinfo (0.3.41)
-    websocket (1.0.7)
+    websocket (1.2.1)
     xpath (2.0.0)
       nokogiri (~> 1.3)
     yard (0.8.7.4)
diff --git a/pkgs/applications/version-management/redmine/Gemfile.nix b/pkgs/applications/version-management/redmine/Gemfile.nix
index a155cd5c7399..a7339097b146 100644
--- a/pkgs/applications/version-management/redmine/Gemfile.nix
+++ b/pkgs/applications/version-management/redmine/Gemfile.nix
@@ -61,9 +61,9 @@ version = "2.1.0";
 }
 {
 name = "childprocess";
-hash = "9cebed1bd68f7ba0deb54683a5c05a8c3e79037f682b5d0a6ecd1d4472bbb289";
-url = "http://rubygems.org/downloads/childprocess-0.5.3.gem";
-version = "0.5.3";
+hash = "9b583295a11932d2eeffa1e8f5b8fb2fb0064a2f0111ad98c3b752b94f80bf33";
+url = "http://rubygems.org/downloads/childprocess-0.5.5.gem";
+version = "0.5.5";
 }
 {
 name = "coderay";
@@ -85,9 +85,9 @@ version = "1.5.5";
 }
 {
 name = "ffi";
-hash = "57977d095c1c324ac1cb134863180b34d5743fed2b6d7528adc5ec71a581e320";
-url = "http://rubygems.org/downloads/ffi-1.9.3.gem";
-version = "1.9.3";
+hash = "0d2ef90163eef8545689e8dfc27fb1245a2d82e3500d587de1e38290629e662f";
+url = "http://rubygems.org/downloads/ffi-1.9.5.gem";
+version = "1.9.5";
 }
 {
 name = "hike";
@@ -259,9 +259,9 @@ version = "1.1.6";
 }
 {
 name = "selenium-webdriver";
-hash = "d870fbc19830c86efba186145a16e9ac94ba64fa2898fb7ae94a7876d8e7d213";
-url = "http://rubygems.org/downloads/selenium-webdriver-2.42.0.gem";
-version = "2.42.0";
+hash = "09fe4374d1541cb45403ad1238c2d88129f3afb985218635af087a06c99a521a";
+url = "http://rubygems.org/downloads/selenium-webdriver-2.43.0.gem";
+version = "2.43.0";
 }
 {
 name = "shoulda";
@@ -313,9 +313,9 @@ version = "0.3.41";
 }
 {
 name = "websocket";
-hash = "807f6144bf4c316deb4006b0737f0ce677dfbf4cdc9db1bb9276e19204f92ecb";
-url = "http://rubygems.org/downloads/websocket-1.0.7.gem";
-version = "1.0.7";
+hash = "e626c8c3e8593735d900265fb1fc3439fd06b394069860177d8f40733b12ae9e";
+url = "http://rubygems.org/downloads/websocket-1.2.1.gem";
+version = "1.2.1";
 }
 {
 name = "xpath";
diff --git a/pkgs/applications/version-management/redmine/bootstrap.nix b/pkgs/applications/version-management/redmine/bootstrap.nix
index 12731e34f029..4b4359603c9b 100644
--- a/pkgs/applications/version-management/redmine/bootstrap.nix
+++ b/pkgs/applications/version-management/redmine/bootstrap.nix
@@ -37,8 +37,9 @@ in stdenv.mkDerivation rec {
       --with-pkg-config \
       --with-pg-config=${postgresql}/bin/pg_config
 
-    bundle install --without development test rmagick --path /tmp/redmine-${version}
+    bundle install --verbose --without development test rmagick --path /tmp/redmine-${version}
 
-    ruby generate_nix_requirements.rb
+    HOME="/tmp/redmine-${version}" ruby generate_nix_requirements.rb
+    rm -R /tmp/gems
   '';
 }
