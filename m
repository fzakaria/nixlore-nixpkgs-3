From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] todoman: remove glibLocale when it's not needed
Date: Fri, 15 May 2020 05:28:58 +0000
Message-ID: <87864.patch.c011a6b32193@nixpkgs.nixlore.dev>
In-Reply-To: <87864@nixpkgs.nixlore.dev>
References: <87864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87864/commits/c011a6b32193e94954e2b262866619525fa0b93e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why they were there in the first place :/.
---
 pkgs/applications/office/todoman/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index ca733f5fad16..163673afb253 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -17,17 +17,9 @@ buildPythonApplication rec {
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
@@ -51,12 +43,10 @@ buildPythonApplication rec {
     pytest
     pytestrunner
     pytestcov
+    glibcLocales
   ];
 
-  makeWrapperArgs = [
-    "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
-    "--set CHARSET en_us.UTF-8"
-  ];
+  LC_ALL = "en_US.UTF-8";
 
   postInstall = ''
     installShellCompletion --bash contrib/completion/bash/_todo
