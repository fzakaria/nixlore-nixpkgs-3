From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 06:57:30 +0000
Message-ID: <66346.rc312350479@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312350479
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -21,30 +21,30 @@ in
> [...]
>          description = ''
>            Charybdis IRC daemon configuration file.
>          '';
>        };
>  
>        statedir = mkOption {
> -        type = types.string;
> +        type = types.str;

I wanted to suggest `types.path`, but then I've recalled about a problem this may introduce - https://github.com/NixOS/nixpkgs/pull/57168.

So maybe some new type `types.strPath` or `types.statePath` should be introduced, which is `either str path` but does check if string starts with `/`, and does `toString path` if path object was provided.
