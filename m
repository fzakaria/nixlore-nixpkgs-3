From: "Hugo Tavares Reis" <hugo@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixnote2: fix icon and version
Date: Fri, 09 Mar 2018 11:51:20 +0000
Message-ID: <36631.patch.6e5cd9cbfbfd@nixpkgs.nixlore.dev>
In-Reply-To: <36631@nixpkgs.nixlore.dev>
References: <36631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36631/commits/6e5cd9cbfbfd9d6a0188ba909fec1c593706be88
X-GitHub-Login: htr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nixnote2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/nixnote2/default.nix b/pkgs/applications/misc/nixnote2/default.nix
index 971da8ba0483..4ac152c26694 100644
--- a/pkgs/applications/misc/nixnote2/default.nix
+++ b/pkgs/applications/misc/nixnote2/default.nix
@@ -24,8 +24,14 @@ mkDerivation rec {
         --replace '#include <poppler-qt5.h>' '#include <poppler/qt5/poppler-qt5.h>'
     done
 
+    substituteInPlace help/about.html --replace '__VERSION__' '${version}'
+
     substituteInPlace nixnote.cpp --replace 'tidyProcess.start("tidy' 'tidyProcess.start("${html-tidy}/bin/tidy'
   '';
+  
+  postInstal = ''
+    cp images/windowIcon.png $out/share/pixmaps/nixnote2.png
+  '';
 
   meta = with stdenv.lib; {
     description = "An unofficial client of Evernote";
