From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Thu, 07 May 2020 11:29:47 +0000
Message-ID: <87016.rc421433708@nixpkgs.nixlore.dev>
In-Reply-To: <87016.patch.23ba50611321@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev> <87016.patch.23ba50611321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#discussion_r421433708
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -95,7 +95,9 @@ with lib;
> [...]
>      assertions = [
>        {
> -        # generic catch if the NixOS module adding to nssModules does not prevent it with specific message.
> +        # Prevent users from disabling nscd, with nssModules being set.
> +        # If disabling nscd is really necessary, it's still possible to opt out
> +        # by forcing config.system.nssModules to [].
>          assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
>          message = "Loading NSS modules from path ${config.system.nssModules.path} requires nscd being enabled.";

IMHO that message should also tell you which option triggers this not just the value of it. Mentioning both option names (systemd.nssModules.path and services.nscd.enable) is probably desireable here. You shouldn't need a nixpkgs checkout to figure out what the condition to the message is. Often the code is much cleaner than the messages.
