From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] storebrowse: mark broken
Date: Thu, 09 Jun 2016 16:27:54 +0000
Message-ID: <16093.patch.6e709b180e83@nixpkgs.nixlore.dev>
In-Reply-To: <16093@nixpkgs.nixlore.dev>
References: <16093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16093/commits/6e709b180e83c275f49ba0520e598509c2827abe
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`storebrowse` depends on https://code.google.com/archive/p/gosqlite/
which leads to gosqlite.googlecode.com/hg/sqlite which now 404s.
---
 pkgs/tools/system/storebrowse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/storebrowse/default.nix b/pkgs/tools/system/storebrowse/default.nix
index aa510a28c231..40332f7b0d44 100644
--- a/pkgs/tools/system/storebrowse/default.nix
+++ b/pkgs/tools/system/storebrowse/default.nix
@@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = http://viric.name/cgi-bin/storebrowse;
     license = stdenv.lib.licenses.agpl3Plus;
+    broken = true;
   };
 }
