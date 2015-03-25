From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nano: bump to 2.4.0
Date: Wed, 25 Mar 2015 23:03:22 +0000
Message-ID: <6986.patch.1533a9aef5ff@nixpkgs.nixlore.dev>
In-Reply-To: <6986@nixpkgs.nixlore.dev>
References: <6986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6986/commits/1533a9aef5ff0cedce866600c9bb8327c4373f99
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also set license, platforms, and add myself as maintainer.

Changes in this version include a fully functional undo system,
vim-compatible file locking, linter support, formatter support,
and improved highlighter flexibility.
---
 pkgs/applications/editors/nano/default.nix | 24 +++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index caea8758d958..2e48eadb0a23 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -1,22 +1,22 @@
 { stdenv, fetchurl, ncurses, gettext }:
 
-stdenv.mkDerivation (rec {
-  pname = "nano";
-  version = "2.3.6";
-
-  name = "${pname}-${version}";
-
+stdenv.mkDerivation rec {
+  name = "nano-${version}";
+  version = "2.4.0";
   src = fetchurl {
     url = "mirror://gnu/nano/${name}.tar.gz";
-    sha256 = "a74bf3f18b12c1c777ae737c0e463152439e381aba8720b4bc67449f36a09534";
+    sha256 = "1gbm9bcv4k55y01r5q8a8a9s3yrrgq3z5jxxiij3wl404r8gnxjh";
   };
-
   buildInputs = [ ncurses gettext ];
+  configureFlags = ''
+    --sysconfdir=/etc
+  '';
 
-  configureFlags = "sysconfdir=/etc";
-
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://www.nano-editor.org/;
     description = "A small, user-friendly console text editor";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ joachifm ];
+    platforms = platforms.all;
   };
-})
+}
