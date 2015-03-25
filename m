From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nano: make NLS optional
Date: Wed, 25 Mar 2015 23:03:23 +0000
Message-ID: <6986.patch.e1f6d349ec04@nixpkgs.nixlore.dev>
In-Reply-To: <6986@nixpkgs.nixlore.dev>
References: <6986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6986/commits/e1f6d349ec0435b116e1fe810c95f12076f60d54
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/nano/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index 2e48eadb0a23..1c0238451995 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -1,4 +1,12 @@
-{ stdenv, fetchurl, ncurses, gettext }:
+{ stdenv, fetchurl
+, ncurses
+, gettext ? null
+, enableNls ? false
+}:
+
+assert enableNls -> (gettext != null);
+
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "nano-${version}";
@@ -7,12 +15,13 @@ stdenv.mkDerivation rec {
     url = "mirror://gnu/nano/${name}.tar.gz";
     sha256 = "1gbm9bcv4k55y01r5q8a8a9s3yrrgq3z5jxxiij3wl404r8gnxjh";
   };
-  buildInputs = [ ncurses gettext ];
+  buildInputs = [ ncurses ] ++ optional enableNls gettext;
   configureFlags = ''
     --sysconfdir=/etc
+    ${optionalString (!enableNls) "--disable-nls"}
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     homepage = http://www.nano-editor.org/;
     description = "A small, user-friendly console text editor";
     license = licenses.gpl3Plus;
