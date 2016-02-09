From: "tg(x)" <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] irssi-otr: fetchFromGithub
Date: Tue, 09 Feb 2016 23:07:05 +0000
Message-ID: <12907.patch.0137d4c6ff8a@nixpkgs.nixlore.dev>
In-Reply-To: <12907@nixpkgs.nixlore.dev>
References: <12907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12907/commits/0137d4c6ff8a25041e49e37e62524e9edd3452f9
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/irc/irssi/otr/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/irc/irssi/otr/default.nix b/pkgs/applications/networking/irc/irssi/otr/default.nix
index 33fe5b799dba..bf462c09f54a 100644
--- a/pkgs/applications/networking/irc/irssi/otr/default.nix
+++ b/pkgs/applications/networking/irc/irssi/otr/default.nix
@@ -1,14 +1,15 @@
-{ stdenv, fetchurl, libotr, automake, autoconf, libtool, glib, pkgconfig, irssi }:
+{ stdenv, fetchFromGitHub, libotr, automake, autoconf, libtool, glib, pkgconfig, irssi }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "irssi-otr-${version}";
   version = "1.0.0";
 
-  src = fetchurl {
-    url = "https://github.com/cryptodotis/irssi-otr/archive/v${version}.tar.gz";
-    name = "${name}.tar.gz";
-    sha256 = "bad09a2853ea6fb1a7af42c8f15868fd3ce45f973be90c78944ddf04f8ab517e";
+  src = fetchFromGitHub {
+    owner = "cryptodotis";
+    repo = "irssi-otr";
+    rev = "v${version}";
+    sha256 = "139jawz3la6k91fy5kpgr6zvljl14n0fdpz72n2zw6wql69xlnnl";
   };
 
   patchPhase = ''
