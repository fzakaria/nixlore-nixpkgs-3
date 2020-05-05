From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 18:04:51 +0000
Message-ID: <86940.rc420305077@nixpkgs.nixlore.dev>
In-Reply-To: <86940.rc420095992@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.rc420095992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420305077
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -827,6 +827,27 @@ in
> [...]
> +    # Systemd provides various NSS modules to look up dynamic users, locally
> +    # configured IP adresses and local container hostnames.
> +    # On NixOS, these can only be passed to the NSS system via nscd (and its
> +    # LD_LIBRARY_PATH), which is why it's usually a very good idea to have nscd
> +    # enabled (also see the config.nscd.enable description).
> +    # While there is already an assertion in place complaining loudly about
> +    # having nssModules configured and nscd disabled, for some reason we still
> +    # check for nscd being enabled before adding to nssModules.

I hope @florianjacob can shed some light on this. I think we should never have to add vague comments like `for some reason we still check for nscd being enabled before adding to nssModules.` The source should be a place of truth :) If we can't figure it out and the original authors don't respond we might as well change the implementation until we encounter errors and can properly document them.
