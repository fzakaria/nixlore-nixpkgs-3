From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Fri, 27 Dec 2019 06:44:15 +0000
Message-ID: <74316.rc361594074@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc357924183@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc357924183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r361594074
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

changed to disableUnprivilegedNspawn
