From: "toogley" <toogley@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: 2017-10-27 -> 2017-12-08
Date: Sat, 09 Dec 2017 11:00:35 +0000
Message-ID: <32502.patch.b94499a77777@nixpkgs.nixlore.dev>
In-Reply-To: <32502@nixpkgs.nixlore.dev>
References: <32502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32502/commits/b94499a777772c6a87ad75e80e43f2a6865f675e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/neomutt/default.nix           | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index f72fdba52f8b..4b9c6c842e5d 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -15,14 +15,14 @@ let
   '';
 
 in stdenv.mkDerivation rec {
-  version = "20171027";
+  version = "20171208";
   name = "neomutt-${version}";
 
   src = fetchFromGitHub {
     owner  = "neomutt";
     repo   = "neomutt";
     rev    = "neomutt-${version}";
-    sha256 = "0pwc5zdxc9h23658dfkzndfj1ld3ijyvcxmsiv793y3i4dig0s3n";
+    sha256 = "1fn28q4akfz0nq3ysp8n53j8yqp2mx6yhbvb59c4zm6zgd4qzgp1";
   };
 
   buildInputs = [
@@ -51,20 +51,17 @@ in stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--enable-debug"
-    "--enable-gpgme"
-    "--enable-notmuch"
-    "--with-curses"
-    "--with-gss"
+    "--with-ui=ncurses"
+    "--debug"
+    "--gss"
+    "--idn"
+    "--gpgme"
+    "--homespool=1"
     "--with-homespool=mailbox"
-    "--with-idn"
-    "--with-lmdb"
-    "--with-mailpath="
-    "--with-sasl"
-    "--with-ssl"
-
-    # Look in $PATH at runtime, instead of hardcoding /usr/bin/sendmail
-    "ac_cv_path_SENDMAIL=sendmail"
+    "--ssl"
+    "--sasl"
+    "--notmuch"
+    "--lmdb"
   ];
 
   # Fix missing libidn in mutt;
@@ -72,6 +69,8 @@ in stdenv.mkDerivation rec {
   # like pgpring, pgpewrap, ...
   NIX_LDFLAGS = "-lidn";
 
+  configureScript = "./configure.autosetup";
+
   postInstall = ''
     cp ${muttWrapper} $out/bin/mutt
     wrapProgram "$out/bin/neomutt" --prefix PATH : "$out/lib/neomutt"
@@ -85,3 +84,4 @@ in stdenv.mkDerivation rec {
     platforms   = platforms.unix;
   };
 }
+
