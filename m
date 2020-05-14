From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 03:58:55 +0000
Message-ID: <86376.rc424857390@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc423483516@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc423483516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424857390
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsweeper/default.nix b/pkgs/tools/admin/awsweeper/default.nix
> @@ -1,17 +1,22 @@
> [...]
> +{ lib, buildGoModule, fetchurl, fetchFromGitHub }:
>  
>  buildGoModule rec {
>    pname = "awsweeper";
>    version = "0.7.0";
>  
> +  patches = fetchurl {
> +    url = "https://raw.githubusercontent.com/c00w/patches/master/awskeeper.patch";

mockgen Doesn't like it - added comment.
