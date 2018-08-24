From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] todoman: limit to linux
Date: Fri, 24 Aug 2018 10:26:55 +0000
Message-ID: <45570.patch.2abe3956e46b@nixpkgs.nixlore.dev>
In-Reply-To: <45570@nixpkgs.nixlore.dev>
References: <45570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45570/commits/2abe3956e46b4cbac2096766e49cca384049947a
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibcLocales doesn't exist on Darwin
---
 pkgs/applications/office/todoman/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index 65fa7e061fee..a7d93c3b0cb9 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -34,7 +34,7 @@ buildPythonApplication rec {
     rm tests/test_main.py
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/pimutils/todoman;
     description = "Standards-based task manager based on iCalendar";
     longDescription = ''
@@ -50,7 +50,8 @@ buildPythonApplication rec {
 
       Todoman is part of the pimutils project
     '';
-    license = stdenv.lib.licenses.isc;
-    maintainers = with stdenv.lib.maintainers; [ leenaars ];
+    license = licenses.isc;
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.linux;
   };
 }
