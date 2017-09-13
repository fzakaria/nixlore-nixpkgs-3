From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.defaultMailServer.authPassFile: allow types.path
Date: Wed, 13 Sep 2017 19:47:36 +0000
Message-ID: <29298.rc138720453@nixpkgs.nixlore.dev>
In-Reply-To: <29298.rc138534797@nixpkgs.nixlore.dev>
References: <29298@nixpkgs.nixlore.dev> <29298.rc138534797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29298#discussion_r138720453
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -103,9 +103,9 @@ in
>        };
>  
>        authPassFile = mkOption {
> -        type = types.nullOr types.str;
> +        type = types.nullOr (types.either types.str types.path);
>          default = null;
> -        example = "/run/keys/ssmtp-authpass";
> +        example = /run/keys/ssmtp-authpass;

Per https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L167, `types.path` is just a `str` that must begin with a forward slash.

I think it's generally hard to enforce stuff not being copied into the store via module options because nix probably will have evaluated the value (and hence copied stuff into the store) before it gets a chance to do the type-check. So if we added, say, `types.keyPath` with the proviso that the value could not point into the store, nix might still copy the file into the Store despite module eval ultimately failing type-check.
