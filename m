From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/31]_Fix_non-chrooted_(stdenv-native)_builds_that_have?= =?utf-8?q?_`man`_on_path_enabling_building_of_built-in_manual,_while_chro?= =?utf-8?q?oted_builds_(hydra)_will_not=E2=80=A6?=
Date: Mon, 16 Nov 2015 16:26:09 +0000
Message-ID: <11067.patch.e9d6da77cdda@nixpkgs.nixlore.dev>
In-Reply-To: <11067@nixpkgs.nixlore.dev>
References: <11067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11067/commits/e9d6da77cdda475d225e6b23f558005c7cc1ca20
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 14687817835a..3c77d2a6c8d6 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
+      "--disable-manual"
       ( if sslSupport then "--with-ssl=${openssl}" else "--without-ssl" )
       ( if scpSupport then "--with-libssh2=${libssh2}" else "--without-libssh2" )
       ( if ldapSupport then "--enable-ldap" else "--disable-ldap" )
