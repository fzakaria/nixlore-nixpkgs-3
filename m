From: "Louis Bettens" <louis@bettens.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sl: Use the definition in lib.licenses instead of the bare string
Date: Tue, 24 Jun 2014 14:16:57 +0000
Message-ID: <3072.patch.1c24237db3f8@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072/commits/1c24237db3f8e2661cba3c3552e41d0571cab189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case the definition changes.
---
 pkgs/tools/misc/sl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/sl/default.nix b/pkgs/tools/misc/sl/default.nix
index 52745265dd13..e851f6cebcdd 100644
--- a/pkgs/tools/misc/sl/default.nix
+++ b/pkgs/tools/misc/sl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses }:
+{ stdenv, fetchurl, ncurses, lib }:
 
 stdenv.mkDerivation {
   name = "sl-3.03";
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = http://www.tkl.iis.u-tokyo.ac.jp/~toyoda/index_e.html;
-    license = "free-other";
+    license = lib.licenses.freeOther;
     description = "Steam Locomotive runs across your terminal when you type 'sl'";
     platforms = with stdenv.lib.platforms; linux;
   };
