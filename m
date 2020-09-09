From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Wed, 09 Sep 2020 17:43:09 +0000
Message-ID: <87268.rc485802828@nixpkgs.nixlore.dev>
In-Reply-To: <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.patch.3c49151f154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r485802828
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -713,15 +717,21 @@ in
> 
>    config = mkIf (config.boot.enableContainers) (let
> 
> +    warnings = flatten [
> +      (optional (config.virtualisation.containers.enable && versionOlder config.system.stateVersion "20.09") ''
> +        Enabling both boot.enableContainers & virtualisation.containers on system.stateVersion < 20.09 is unsupported.

I'm very sorry if I forgot about something we discussed in the past, but I'm quite unhappy with this since it's generally a bad idea to bump your system's `stateVersion`. This basically means that each system which was provisioned before 20.09 cannot use `virtualisation.containers`.

Wouldn't it be possible to add e.g. an option `stateDir` for `nixos-containers` which is `mkDefault "/var/lib/containers"` on `stateVersion<20.09` and `mkDefault "/var/lib/nixos-containers"` on `stateVersion<=20.09`?

Then you could warn if `/var/lib/containers` is used and an admin could alter `statePath` as soon as all containers are migrated. If that (optional) migration is done, both tools would be usable on one system.
