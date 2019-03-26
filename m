From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkon: 3.0.1 -> 3.1.0
Date: Tue, 26 Mar 2019 01:52:51 +0000
Message-ID: <58315.patch.5707ebb5ba7c@nixpkgs.nixlore.dev>
In-Reply-To: <58315@nixpkgs.nixlore.dev>
References: <58315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58315/commits/5707ebb5ba7ce31b443b86a8533e5dbcc6ba048a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.falkon.org/2019/03/19/falkon-310-released/
---
 pkgs/applications/networking/browsers/falkon/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
index ff16ddb90f69..c907cfa50ed0 100644
--- a/pkgs/applications/networking/browsers/falkon/default.nix
+++ b/pkgs/applications/networking/browsers/falkon/default.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "falkon-${version}";
-  version = "3.0.1";
+  pname = "falkon";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner  = "KDE";
-    repo   = "falkon";
+    repo   = pname;
     rev    = "v${version}";
     sha256 = "1ay1ljrdjcfqwjv4rhf4psh3dfihnvhpmpqcayd3p9lh57x7fh41";
   };
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "QtWebEngine based cross-platform web browser";
-    homepage    = https://community.kde.org/Incubator/Projects/Falkon;
+    homepage    = https://www.falkon.org/;
     license     = licenses.gpl3;
     maintainers = with maintainers; [ peterhoeg ];
     platforms   = platforms.unix;
