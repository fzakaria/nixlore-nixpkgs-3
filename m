From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/71] update patch comments
Date: Sun, 26 Oct 2014 20:11:06 +0000
Message-ID: <4677.patch.8c072a33a162@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/8c072a33a162405ed91839f00f1e427f62aa1309
X-GitHub-Login: cstrahan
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
index cff21c900f57..763c61fa55b1 100644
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
