From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: enable cross-compilation
Date: Mon, 26 Nov 2018 15:51:50 +0000
Message-ID: <50935.rc236309972@nixpkgs.nixlore.dev>
In-Reply-To: <50935.rc235889963@nixpkgs.nixlore.dev>
References: <50935@nixpkgs.nixlore.dev> <50935.rc235889963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50935#discussion_r236309972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -24,15 +25,16 @@ stdenv.mkDerivation rec {
>      patchShebangs tests
>    '';
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.pkgconfig ];

Your approach seems the right for lighttpd. They respect `$CC` for cross-compiling but looking for the host cc to build `lemon`. `pkgconfig` can stay however in `nativeBuildInputs`:

```diff
diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index 41394d3bcea..04640207a7b 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, pcre, libxml2, zlib, attr, bzip2, which, file
+{ stdenv, fetchurl, autoreconfHook, pkgconfig
+, pcre, libxml2, zlib, attr, bzip2, which, file
 , openssl, enableMagnet ? false, lua5_1 ? null
 , enableMysql ? false, mysql ? null
 , enableLdap ? false, openldap ? null
@@ -24,8 +25,8 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs tests
   '';
-
-  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.pkgconfig ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ pkgconfig autoreconfHook ];
   buildInputs = [ pcre libxml2 zlib attr bzip2 which file openssl ]
              ++ stdenv.lib.optional enableMagnet lua5_1
              ++ stdenv.lib.optional enableMysql mysql.connector-c
```
