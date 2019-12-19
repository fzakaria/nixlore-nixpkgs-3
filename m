From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 23:42:53 +0000
Message-ID: <76056.rc360171560@nixpkgs.nixlore.dev>
In-Reply-To: <76056.patch.50db72d5486c@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.patch.50db72d5486c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360171560
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -105,7 +105,7 @@ let
>      to run all update scripts for all packages that lists \`garbas\` as a maintainer
>      and have \`updateScript\` defined, or:
>  
> -        % nix-shell maintainers/scripts/update.nix --argstr package garbas
> +        % nix-shell maintainers/scripts/update.nix --argstr package gnome3

I actually think several things aren't correct here. This should be like `maintainer $maintainer_attr`, and to run for a specific package below should be `package`. This is out of scope and has various other inaccuracy, can you drop the commit?
