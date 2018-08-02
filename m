From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cli: init at 2.16.5
Date: Thu, 02 Aug 2018 21:47:08 +0000
Message-ID: <44353.rc207385254@nixpkgs.nixlore.dev>
In-Reply-To: <44353.patch.e6077f3afaec@nixpkgs.nixlore.dev>
References: <44353@nixpkgs.nixlore.dev> <44353.patch.e6077f3afaec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44353#discussion_r207385254
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -56,7 +56,7 @@ let
>        ) dependencies);
>  
>    # Recursively composes the dependencies of a package
> -  composePackage = { name, packageName, src, dependencies ? [], ... }:
> +  composePackage = { name, packageName, src, dependencies ? [], ... }@args:

Why this? Was just removed recently because `args` isn't used.
