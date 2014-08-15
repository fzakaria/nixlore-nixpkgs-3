From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: fix for sendmail path
Date: Fri, 15 Aug 2014 19:19:11 +0000
Message-ID: <3619.patch.23da6f9ca42a@nixpkgs.nixlore.dev>
In-Reply-To: <3619@nixpkgs.nixlore.dev>
References: <3619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3619/commits/23da6f9ca42a988bd393eeb93425bd842ab2a7c9
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         | 1 +
 pkgs/tools/networking/mailutils/default.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)
 mode change 100644 => 100755 pkgs/tools/networking/mailutils/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b1c3f6bcdd23..184fd7036a0f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -68,6 +68,7 @@
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
   msackman = "Matthew Sackman <matthew@wellquite.org>";
+  nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   offline = "Jaka Hudoklin <jakahudoklin@gmail.com>";
diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
old mode 100644
new mode 100755
index 0453567c449b..4c1001310ae1
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, gettext, gdbm, libtool, pam, readline
-, ncurses, gnutls, mysql, guile, texinfo, gnum4, dejagnu }:
+, ncurses, gnutls, mysql, guile, texinfo, gnum4, dejagnu, sendmailPath ? "/var/setuid-wrappers/sendmail" }:
 
 /* TODO: Add GNU SASL, GNU GSSAPI, and FreeBidi.  */
 
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./path-to-cat.patch ./no-gets.patch ];
 
+  configureFlags = "--with-path-sendmail=${sendmailPath}";
+
   buildInputs =
    [ gettext gdbm libtool pam readline ncurses
      gnutls mysql guile texinfo gnum4 ]
