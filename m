From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] notmuch: improve deps handling
Date: Tue, 07 Apr 2020 14:03:59 +0000
Message-ID: <84610.patch.090e61915341@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610/commits/090e619153417f2b6dce6c9107e43fb8c9247084
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl & python are build inputs only, emacs & ruby are runtime dependency
if you want to use this feature.
---
 .../mailreaders/notmuch/default.nix           | 34 ++++++++++++-------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 570640283cd2..8787dbdb58f2 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -1,12 +1,15 @@
 { fetchurl, stdenv
 , pkgconfig, gnupg
 , xapian, gmime, talloc, zlib
-, doxygen, perl, texinfo
-, pythonPackages
-, emacs
-, ruby
 , which, dtach, openssl, bash, gdb, man
-, withEmacs ? false
+, texinfo
+, perl
+, python3
+, withDocs ? true
+, withRuby ? true
+, ruby ? null
+, withEmacs ? true
+, emacs ? null
 }:
 
 with stdenv.lib;
@@ -27,16 +30,18 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkgconfig
-    texinfo                   # (optional) documentation -> doc/INSTALL
-  ] ++ optional withEmacs [ emacs ];
+    python3
+    perl
+    texinfo
+  ];
 
   buildInputs = [
     gnupg                     # undefined dependencies
     xapian gmime talloc zlib  # dependencies described in INSTALL
-    perl
-    pythonPackages.python
-    ruby
-  ];
+  ]
+    ++ optional withRuby [ ruby ]
+    ++ optional withEmacs [ emacs ]
+  ;
 
   postPatch = ''
     patchShebangs configure
@@ -54,8 +59,11 @@ stdenv.mkDerivation rec {
     "--zshcompletiondir=${placeholder "out"}/share/zsh/site-functions"
     "--bashcompletiondir=${placeholder "out"}/share/bash-completion/completions"
     "--infodir=${placeholder "info"}"
-  ] ++ optional (!withEmacs) "--without-emacs"
-    ++ optional (isNull ruby) "--without-ruby";
+  ]
+    ++ optionals (!withEmacs) [ "--without-emacs" ]
+    ++ optionals (!withDocs) [ "--without-docs" ]
+    ++ optionals (!withRuby) [ "--without-ruby" ]
+  ;
 
   # Notmuch doesn't use autoconf and consequently doesn't tag --bindir and
   # friends
