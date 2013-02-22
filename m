From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bacula: fix version mismatch between name and src attribute
Date: Fri, 22 Feb 2013 20:11:18 +0000
Message-ID: <332.patch.2c4d695a1bde@nixpkgs.nixlore.dev>
In-Reply-To: <332@nixpkgs.nixlore.dev>
References: <332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332/commits/2c4d695a1bde57ed6be5af24eebf8ab0ce988678
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 207443b1849e7b1ce65059d2fdad81db04cc75d8 ("upgrade bacula")
updated the backula version in the src attribute but forgot to update
the version number in the name attribute.
---
 pkgs/tools/backup/bacula/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/bacula/default.nix b/pkgs/tools/backup/bacula/default.nix
index f0a6ade8444b..9af44446c788 100644
--- a/pkgs/tools/backup/bacula/default.nix
+++ b/pkgs/tools/backup/bacula/default.nix
@@ -1,7 +1,7 @@
 {stdenv, fetchurl, sqlite, zlib, acl, ncurses, openssl, readline}:
 
 stdenv.mkDerivation {
-  name = "bacula-5.0.3";
+  name = "bacula-5.2.13";
 
   src = fetchurl {
     url = mirror://sourceforge/bacula/bacula-5.2.13.tar.gz;
