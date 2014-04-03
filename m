From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_31/31]_Fix_non-chrooted_(stdenv-native)_builds_that_have?= =?utf-8?q?_`man`_on_path_enabling_building_of_built-in_manual,_while_chro?= =?utf-8?q?oted_builds_(hydra)_will_not=E2=80=A6?=
Date: Thu, 03 Apr 2014 17:17:32 +0000
Message-ID: <2117.patch.1170c888754c@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/1170c888754c159a3c875d21b52b09919c109cf7
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 3d23d7950fbe..7d9017adeff6 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
+      "--disable-manual"
       ( if sslSupport then "--with-ssl=${openssl}" else "--without-ssl" )
       ( if scpSupport then "--with-libssh2=${libssh2}" else "--without-libssh2" )
     ]
