From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update silc-client to 1.1.11
Date: Thu, 19 Feb 2015 18:57:25 +0000
Message-ID: <6459.patch.48f4290cd815@nixpkgs.nixlore.dev>
In-Reply-To: <6459@nixpkgs.nixlore.dev>
References: <6459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6459/commits/48f4290cd815f5d847e4b5e0a94c119cc7fe3644
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/silc-client/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/silc-client/default.nix b/pkgs/applications/networking/instant-messengers/silc-client/default.nix
index 4ce098e6ca46..133a15aebf8a 100644
--- a/pkgs/applications/networking/instant-messengers/silc-client/default.nix
+++ b/pkgs/applications/networking/instant-messengers/silc-client/default.nix
@@ -5,19 +5,19 @@
 # http://marc.info/?l=silc-devel&m=125610477802211
 
 let
-  basename = "silc-client-1.1.8";
+  basename = "silc-client-1.1.11";
 in
 stdenv.mkDerivation {
   name = basename + stdenv.lib.optionalString enablePlugin "-irssi-plugin";
 
   src = fetchurl {
-    url = "http://silcnet.org/download/client/sources/${basename}.tar.bz2";
-    sha256 = "1qnk35g8sbnfps3bq2k9sy0ymlsijh5n8z59m2ccq4pkmqbfqgv2";
+    url = "mirror://sourceforge/silc/silc/client/sources/${basename}.tar.bz2";
+    sha256 = "13cp3fmdnj8scjak0d2xal3bfvs2k7ssrwdhp0zl6jar5rwc7prn";
   };
 
-  dontDisableStatic = true;
+  enableParallelBuilding = true;
 
-  patches = [ ./server_setup.patch ];
+  dontDisableStatic = true;
 
   configureFlags = "--with-ncurses=${ncurses}";
 
