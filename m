From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 25 Dec 2019 08:29:39 +0000
Message-ID: <74316.rc361279818@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc357924183@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc357924183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r361279818
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -105,29 +171,40 @@ in {
> [...]
> -      description = "Definition of systemd-nspawn configurations.";
> +      description = ''
> +        Definition of <citerefentry><refentrytitle>systemd.nspawn</refentrytitle>
> +        <manvolnum>5</manvolnum></citerefentry> configurations.
> +      '';
> +    };
> +
> +    systemd.customContainers = mkOption {

> Also, I'm not even sure if we should add a toggle for this 

Exactly, it is not a toggle but just a comment out in my fork. If this breaking change is acceptable, removing this toggle is an option (I'm not sure right direction though).
