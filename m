From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] samba: remove unused packages
Date: Fri, 13 Mar 2020 20:45:10 +0000
Message-ID: <82509.patch.0c43bd4ef832@nixpkgs.nixlore.dev>
In-Reply-To: <82509@nixpkgs.nixlore.dev>
References: <82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82509/commits/0c43bd4ef832d57a7f07ec329c14cdb535c1f559
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index e8c42b776194..f0902a235e6e 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -10,14 +10,10 @@
 , docbook_xml_dtd_42
 , readline
 , popt
-, iniparser
 , libbsd
 , libarchive
-, libiconv
-, gettext
 , krb5Full
 , zlib
-, libaio
 , liburing
 , fam
 , gnutls
@@ -72,18 +68,15 @@ stdenv.mkDerivation rec {
     python
     readline
     popt
-    iniparser
     jansson
     libbsd
     libarchive
     zlib
     fam
-    libiconv
-    gettext
     libunwind
     krb5Full
     gnutls
-  ] ++ optionals stdenv.isLinux [ libaio liburing systemd ]
+  ] ++ optionals stdenv.isLinux [ liburing systemd ]
     ++ optional enableLDAP openldap
     ++ optional (enablePrinting && stdenv.isLinux) cups
     ++ optional enableMDNS avahi
