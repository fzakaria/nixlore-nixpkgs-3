From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] update patch comments
Date: Fri, 08 Aug 2014 03:26:04 +0000
Message-ID: <3491.patch.1b8c9019ac07@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/1b8c9019ac07700f985c5b219d9dcdbfe9162122
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix    | 3 ---
 pkgs/development/interpreters/ruby/patches.nix | 5 +++++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 733beaa534fe..bf37fdeb70db 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -6,9 +6,6 @@
 #
 # use rubyLibs.importGems to call the local file, which has access to all
 # the stuff in here
-#
-# gems here are either super common (rspec) or require patches to work
-# properly (libv8)
 
 { ruby, callPackage, pkgs }:
 
diff --git a/pkgs/development/interpreters/ruby/patches.nix b/pkgs/development/interpreters/ruby/patches.nix
index f2881b604f85..9f5696510fae 100644
--- a/pkgs/development/interpreters/ruby/patches.nix
+++ b/pkgs/development/interpreters/ruby/patches.nix
@@ -1,3 +1,8 @@
+# build-time overrides for some gems
+#
+# gems in here generally involve native extensions; there's no way to tell
+# based on the gemfile
+
 { fetchurl, writeScript, ruby, ncurses, sqlite, libxml2, libxslt, libffi
 , zlib, libuuid, gems, jdk, python, stdenv, libiconvOrEmpty, imagemagick
 , gnumake, pkgconfig, which, postgresql, v8_3_16_14, clang }:
