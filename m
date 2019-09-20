From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Fri, 20 Sep 2019 22:05:50 +0000
Message-ID: <67666.rc326818216@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc326805734@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc326805734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r326818216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -80,69 +82,78 @@ in with lib; {
> [...]
>        };
> -    };
>  
> -    systemd.services.hydron-fetch = {
> -      description = "Import paths into hydron and possibly fetch tags";
> +      postgresql = {
> +        enable = true;
> +        package = pkgs.postgresql_11;

Maybe have an assertion for the version being above X
