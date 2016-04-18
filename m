From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 389-ds-base: fix compilation
Date: Mon, 18 Apr 2016 20:20:35 +0000
Message-ID: <14805.patch.55d90c6bdbbd@nixpkgs.nixlore.dev>
In-Reply-To: <14805@nixpkgs.nixlore.dev>
References: <14805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14805/commits/55d90c6bdbbde6171c5741a985085bcaca5e0929
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple outputs in openldap made this package confused. Remove the
explicit reference to the openldap library and let configure sort it
out.
---
 pkgs/servers/ldap/389/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index 685d365ed185..95dc5ab86790 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
-    "--with-openldap=${openldap}"
+    "--with-openldap"
     "--with-db=${db}"
     "--with-sasl=${cyrus_sasl}"
     "--with-netsnmp=${net_snmp}"
