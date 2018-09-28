From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt_unicode: fixes annoying locale mismatch bug
Date: Fri, 28 Sep 2018 08:42:55 +0000
Message-ID: <47457.patch.57607e75c91e@nixpkgs.nixlore.dev>
In-Reply-To: <47457@nixpkgs.nixlore.dev>
References: <47457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47457/commits/57607e75c91e961fca0c9881025497de11556053
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rxvt_unicode/wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rxvt_unicode/wrapper.nix b/pkgs/applications/misc/rxvt_unicode/wrapper.nix
index 909c267def82..5047f74b88b8 100644
--- a/pkgs/applications/misc/rxvt_unicode/wrapper.nix
+++ b/pkgs/applications/misc/rxvt_unicode/wrapper.nix
@@ -1,4 +1,4 @@
-{ symlinkJoin, rxvt_unicode, makeWrapper, plugins }:
+{ symlinkJoin, rxvt_unicode, makeWrapper, glibcLocales, plugins }:
 
 let
   rxvt_name = builtins.parseDrvName rxvt_unicode.name;
@@ -8,12 +8,14 @@ in symlinkJoin {
 
   paths = [ rxvt_unicode ] ++ plugins;
 
-  buildInputs = [ makeWrapper ];
+  buildInputs = [ makeWrapper glibcLocales ];
 
   postBuild = ''
     wrapProgram $out/bin/urxvt \
+      --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive \
       --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
     wrapProgram $out/bin/urxvtd \
+      --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive \
       --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
   '';
 
