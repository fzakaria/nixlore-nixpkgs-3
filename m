From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 16:10:26 +0000
Message-ID: <50979.rc236079375@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236079375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
>        serviceConfig = {
>          ExecStart = ''
>            ${cfg.package}/bin/redshift \
> -            -l ${providerString} \
> -            -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
> -            -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
> -            ${lib.strings.concatStringsSep " " cfg.extraOptions}
> +            -c ${lib.toINI cfg.config}

`lib` doesn't have a `toINI`, did you even evaluate this? It's in `lib.generators.toINI`
