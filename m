From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: remove optional gss kerberos support
Date: Thu, 17 Dec 2026 16:54:53 +0000
Message-ID: <603839.patch.9c521980bb1d@nixpkgs.nixlore.dev>
In-Reply-To: <603839@nixpkgs.nixlore.dev>
References: <603839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603839/commits/9c521980bb1d37c0a85bceac20dfecbf93a7783d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailutils/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 543af10f9a83..8e2781d8d925 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -12,7 +12,6 @@
   fribidi,
   gdbm,
   gnutls,
-  gss,
   guile,
   libmysqlclient,
   mailcap,
@@ -61,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     gdbm
     gnutls
-    gss
     libmysqlclient
     mailcap
     ncurses
@@ -109,7 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--sysconfdir=/etc"
-    "--with-gssapi"
     "--with-gsasl"
     "--with-mysql"
     "--with-path-sendmail=${system-sendmail}/bin/sendmail"
