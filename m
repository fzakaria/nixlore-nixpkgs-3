From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:40:25 +0000
Message-ID: <64309.rc304109135@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304109135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -18,26 +19,6 @@ in {
> [...]
> -        Your current longitude, between
> -        between <literal>-180.0</literal> and <literal>180.0</literal>. Must be
> -        provided along with latitude.
> -      '';
> -    };
> -
>      provider = mkOption {
>        type = types.enum [ "manual" "geoclue2" ];

I think this can also be put into `locale.nix`, including the `geoclue` enabling
