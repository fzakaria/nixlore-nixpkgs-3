From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Fri, 08 May 2020 16:48:26 +0000
Message-ID: <87016.rc422250475@nixpkgs.nixlore.dev>
In-Reply-To: <87016.rc421434339@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev> <87016.rc421434339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#discussion_r422250475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -829,16 +829,9 @@ in
> [...]
> -    # LD_LIBRARY_PATH), which is why it's usually a very good idea to have nscd
> -    # enabled (also see the config.nscd.enable description).
> -    # While there is already an assertion in place complaining loudly about
> -    # having nssModules configured and nscd disabled, for some reason we still
> -    # check for nscd being enabled before adding to nssModules.
> -    system.nssModules = optional config.services.nscd.enable systemd.out;
> -    system.nssDatabases = mkIf config.services.nscd.enable {
> +    # enable the systemd-provided nss modules

The comment in `nsswitch.nix` is essentially what explains why we need to pass nss modules via nscd, and why it's a bad idea to not do it. I could just drop this comment here, as it just writes what's written again in code immediately afterwards.
