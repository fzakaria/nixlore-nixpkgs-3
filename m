From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Tue, 12 May 2020 06:10:51 +0000
Message-ID: <86376.rc423483516@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.d6162dab509a@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.d6162dab509a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r423483516
X-GitHub-Login: Mic92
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

I also would like a comment here. It is hard for me to review 10MB patches.
Also it would be interesting why our vendoring approach does not work here.
