From: "dbornside" <dan.bornside@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libesmtp: wrong license/wrong license attribute
Date: Thu, 22 Mar 2018 23:34:00 +0000
Message-ID: <37674.patch.4dc0315259df@nixpkgs.nixlore.dev>
In-Reply-To: <37674@nixpkgs.nixlore.dev>
References: <37674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37674/commits/4dc0315259df05fd1121f37d3040a3b2a80c26fd
X-GitHub-Login: danbornside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libesmtp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libesmtp/default.nix b/pkgs/development/libraries/libesmtp/default.nix
index a5db1525137b..49e202f28444 100644
--- a/pkgs/development/libraries/libesmtp/default.nix
+++ b/pkgs/development/libraries/libesmtp/default.nix
@@ -9,10 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "02zbniyz7qys1jmx3ghx21kxmns1wc3hmv80gp7ag7yra9f1m9nh";
   };
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://brianstafford.info/libesmtp/index.html;
     description = "A Library for Posting Electronic Mail";
-    licenses = stdenv.licenses.lgpl3Plus;
+    license = licenses.gpl3;
   };
 }
 
