From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Sat, 14 Dec 2019 15:42:23 +0000
Message-ID: <74316.rc357924183@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r357924183
X-GitHub-Login: Ma27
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

IIRC the ExecStart override was needed as we encountered issues with unprivileged users in systemd-nspawn in conjunction with `DynamicUser=true` in services, so this should probably be enabled by default.

Also, I'm not even sure if we should add a toggle for this (but if we keep this, I guess that this should be something like `systemd.disableUnprivilegedNspawn`).
