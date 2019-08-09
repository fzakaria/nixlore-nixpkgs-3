From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 07:12:14 +0000
Message-ID: <66346.rc312354159@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312354159
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/zope2.nix b/nixos/modules/services/web-servers/zope2.nix
> @@ -23,19 +23,19 @@ let
> [...]
> +        type = types.str;
>          description = "The name of the effective user for the Zope process.";
>        };
>  
>        clientHome = mkOption {
>          default = "/var/lib/zope2/${name}";
> -        type = types.string;
> +        type = types.str;

see https://github.com/NixOS/nixpkgs/pull/66346/files#r312350479
