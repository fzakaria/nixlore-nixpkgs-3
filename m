From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cli: init at 2.16.5
Date: Thu, 02 Aug 2018 22:36:40 +0000
Message-ID: <44353.rc207395558@nixpkgs.nixlore.dev>
In-Reply-To: <44353.rc207385254@nixpkgs.nixlore.dev>
References: <44353@nixpkgs.nixlore.dev> <44353.rc207385254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44353#discussion_r207395558
X-GitHub-Login: Zimmi48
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

I only applied the documented way of adding a package. I have no idea why it's so non-compositional and I have no idea why this reappeared.
