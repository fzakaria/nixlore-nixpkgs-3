From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Tue, 13 Oct 2020 09:37:56 +0000
Message-ID: <87268.rc503810477@nixpkgs.nixlore.dev>
In-Reply-To: <87268.rc485802828@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.rc485802828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r503810477
X-GitHub-Login: adisbladis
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

> I'm very sorry if I forgot about something we discussed in the past, but I'm quite unhappy with this since it's generally a bad idea to bump your system's

This PR doesn't introduce this incompatibility, the incompatibility _already_ exists. What I'm doing right there is making users aware of a dangerous configuration that is already unsupported.

I'm reluctant to add more options at the top-level of this module, especially as it doesn't have any namespacing, but instead introduces new arguments in the `boot` attribute.
