From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Sat, 18 Aug 2018 11:09:19 +0000
Message-ID: <44343.rc211072951@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r211072951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -98,28 +96,26 @@ common = rec { # attributes common to both builds
>  client = stdenv.mkDerivation (common // {
>    name = "mariadb-client-${common.version}";
>  
> -  outputs = [ "bin" "dev" "out" ];
> +  outputs = [ "dev" "out" "man" ];

This is a non-standard output order; I would expect `"out"` to be first in this set.  https://nixos.org/nixpkgs/manual/#multiple-output-file-binaries-first-convention  (same again below)
