From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] todoman: remove glib locale fixes
Date: Sat, 25 Apr 2020 10:39:19 +0000
Message-ID: <85993.patch.2260aed8ada1@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993/commits/2260aed8ada148975cca987c53e801c3514b998c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why they were there in the first place :/.
---
 pkgs/applications/office/todoman/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index ca733f5fad16..c3ba0d0c9012 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -1,6 +1,5 @@
 { stdenv
 , python3
-, glibcLocales
 , installShellFiles
 , jq
 }:
@@ -17,17 +16,9 @@ buildPythonApplication rec {
     sha256 = "16brw2zhm5vamffin6qjb0lxjlj3ba40vaficl851nw2xh2mrdhy";
   };
 
-  LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux
-    "${glibcLocales}/lib/locale/locale-archive";
-  LANG = "en_US.UTF-8";
-  LC_TYPE = "en_US.UTF-8";
-
   nativeBuildInputs = [
     installShellFiles
   ];
-  buildInputs = [
-    glibcLocales
-  ];
   propagatedBuildInputs = with python3.pkgs; [
     atomicwrites
     click
@@ -53,11 +44,6 @@ buildPythonApplication rec {
     pytestcov
   ];
 
-  makeWrapperArgs = [
-    "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
-    "--set CHARSET en_us.UTF-8"
-  ];
-
   postInstall = ''
     installShellCompletion --bash contrib/completion/bash/_todo
     substituteInPlace contrib/completion/zsh/_todo --replace "jq " "${jq}/bin/jq "
