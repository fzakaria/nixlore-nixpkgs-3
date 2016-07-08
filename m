From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use autoreconf, which minor hackery around ChangeLog.
Date: Fri, 08 Jul 2016 01:47:32 +0000
Message-ID: <16792.patch.71b80c7d5cfc@nixpkgs.nixlore.dev>
In-Reply-To: <16792@nixpkgs.nixlore.dev>
References: <16792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16792/commits/71b80c7d5cfc634b607b44616ce1c8b6d92b78cd
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/pidgin-osd/default.nix             | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
index 046439e061dd..9c0f64d6574d 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pidgin, xosd
-, autoconf, automake, libtool } :
+, autoreconfHook } :
 
 stdenv.mkDerivation rec {
   name = "pidgin-osd-0.1.0";
@@ -8,16 +8,19 @@ stdenv.mkDerivation rec {
     sha256 = "11hqfifhxa9gijbnp9kq85k37hvr36spdd79cj9bkkvw4kyrdp3j";
   };
 
-  preConfigure = "./autogen.sh";
-
   makeFlags = "PIDGIN_LIBDIR=$(out)";
 
+  # autoreconf is run such that it *really* wants all the files, and there's no
+  # default ChangeLog.  So make it happy.
+  preAutoreconf = "touch ChangeLog";
+
   postInstall = ''
     mkdir -p $out/lib/pidgin
     ln -s $out/pidgin $out/lib/pidgin
   '';
 
-  buildInputs = [ xosd pidgin autoconf automake libtool ];
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ xosd pidgin ];
 
   meta = with stdenv.lib; {
     homepage = https://github.com/mbroemme/pidgin-osd;
