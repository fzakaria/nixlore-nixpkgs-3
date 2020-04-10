From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: Fix path to krb5kdc
Date: Fri, 10 Apr 2020 23:19:03 +0000
Message-ID: <84951.patch.d391b1b529f4@nixpkgs.nixlore.dev>
In-Reply-To: <84951@nixpkgs.nixlore.dev>
References: <84951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84951/commits/d391b1b529f408bb804a6d21657b28a8ff8c7e9a
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is supposed to be the path to the krb5 executable.
Otherwise you'll get something like:

/nix/store/39g2c748b1y2ja98m1g9jwdg8xhzdzfi-krb5-1.17: Failed to exec
child - Permission denied
---
 pkgs/servers/samba/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 1d6951bb8c1c..8caf7b5ac608 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
          else "--without-ad-dc")
     ++ optionals enableKerberos [
     "--with-system-mitkrb5"
-    "--with-system-mitkdc=${krb5Full}"
+    "--with-system-mitkdc=${krb5Full}/bin/krb5kdc"
   ] ++ optionals (!enableLDAP) [
     "--without-ldap"
     "--without-ads"
