From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_11/29]_Fix_non-chrooted_(stdenv-native)_builds_that_have?= =?utf-8?q?_`man`_on_path_enabling_building_of_built-in_manual,_while_chro?= =?utf-8?q?oted_builds_(hydra)_will_not=E2=80=A6?=
Date: Mon, 16 Nov 2015 15:26:19 +0000
Message-ID: <11066.patch.9ce025e9368c@nixpkgs.nixlore.dev>
In-Reply-To: <11066@nixpkgs.nixlore.dev>
References: <11066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11066/commits/9ce025e9368c31ff78b2c68e29fa6046be020ce4
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index f9f638ec8136..bdee2d45f78f 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
+      "--disable-manual"
       ( if sslSupport then "--with-ssl=${openssl}" else "--without-ssl" )
       ( if scpSupport then "--with-libssh2=${libssh2}" else "--without-libssh2" )
       ( if ldapSupport then "--enable-ldap" else "--disable-ldap" )
