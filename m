From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sat, 31 Aug 2019 10:52:57 +0000
Message-ID: <65222.rc319719923@nixpkgs.nixlore.dev>
In-Reply-To: <65222.rc319719191@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.rc319719191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r319719923
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +let
> +  galeraLibs = buildEnv {
> +    name = "galera-lib-inputs-united";
> +    paths = [ openssl.out boost check ];
> +  };
> +
> +in stdenv.mkDerivation rec {

@disassembler that?
```
diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
index 3fb6ebfbfc9..263a21983e2 100644
--- a/pkgs/servers/sql/mariadb/galera/default.nix
+++ b/pkgs/servers/sql/mariadb/galera/default.nix
@@ -4,13 +4,14 @@
 }:

 let
+  pname = "mariadb-galera";
   galeraLibs = buildEnv {
     name = "galera-lib-inputs-united";
     paths = [ openssl.out boost check ];
   };

-in stdenv.mkDerivation rec {
-  pname = "mariadb-galera";
+in stdenv.mkDerivation {
+  inherit pname;
   inherit version;

   src = fetchFromGitHub {
```
