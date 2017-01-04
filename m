From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pidgin-osd: 0.1.0 -> 0.2.0
Date: Wed, 04 Jan 2017 17:58:01 +0000
Message-ID: <21655.patch.b544c2b0e3b9@nixpkgs.nixlore.dev>
In-Reply-To: <21655@nixpkgs.nixlore.dev>
References: <21655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21655/commits/b544c2b0e3b9d5cd9410b6461601163f9620567b
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also clean up the build a bit, and point to my fork, since the original appears
to be ignoring pull requests.
---
 .../pidgin-plugins/pidgin-osd/default.nix              | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
index 9c0f64d6574d..6235dce5e470 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-osd/default.nix
@@ -2,21 +2,19 @@
 , autoreconfHook } :
 
 stdenv.mkDerivation rec {
-  name = "pidgin-osd-0.1.0";
+  name = "pidgin-osd-0.2.0";
   src = fetchurl {
-    url = https://github.com/mbroemme/pidgin-osd/archive/pidgin-osd-0.1.0.tar.gz;
-    sha256 = "11hqfifhxa9gijbnp9kq85k37hvr36spdd79cj9bkkvw4kyrdp3j";
+    url = https://github.com/edanaher/pidgin-osd/archive/pidgin-osd-0.2.0.tar.gz;
+    sha256 = "1dfb0957wwm5zly4w4g815svhkhvjbj3dgik1lbyac8adh9ks784";
   };
 
-  makeFlags = "PIDGIN_LIBDIR=$(out)";
-
   # autoreconf is run such that it *really* wants all the files, and there's no
   # default ChangeLog.  So make it happy.
   preAutoreconf = "touch ChangeLog";
 
   postInstall = ''
     mkdir -p $out/lib/pidgin
-    ln -s $out/pidgin $out/lib/pidgin
+    mv $out/lib/pidgin-osd.{la,so} $out/lib/pidgin
   '';
 
   nativeBuildInputs = [ autoreconfHook ];
