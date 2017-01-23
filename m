From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hubicfuse: 2.1.0 -> 3.0.0
Date: Mon, 23 Jan 2017 23:46:49 +0000
Message-ID: <22037.rc97444732@nixpkgs.nixlore.dev>
In-Reply-To: <22037.patch.11f878a0e548@nixpkgs.nixlore.dev>
References: <22037@nixpkgs.nixlore.dev> <22037.patch.11f878a0e548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22037#discussion_r97444732
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hubicfuse/default.nix b/pkgs/tools/filesystems/hubicfuse/default.nix
> @@ -1,12 +1,14 @@
> -{ stdenv, fetchurl, pkgconfig, curl, openssl, fuse, libxml2, json_c, file }:
> +{ stdenv, fetchFromGitHub, pkgconfig, curl, openssl, fuse, libxml2, json_c, file }:
>  
>  stdenv.mkDerivation rec {
>    name = "hubicfuse-${version}";
> -  version = "2.1.0";
> +  version = "v3.0.0";

The version of the name [must start with a digit](http://nixos.org/nixpkgs/manual/#sec-package-naming), otherwise nix won't parse this correctly (for `nix-env -u` and `builtins.parseDrvName`) You should add the v prefix to the revision.
