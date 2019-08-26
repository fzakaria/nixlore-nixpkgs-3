From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Mon, 26 Aug 2019 10:01:04 +0000
Message-ID: <67475.rc317536854@nixpkgs.nixlore.dev>
In-Reply-To: <67475.rc317471334@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev> <67475.rc317471334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#discussion_r317536854
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -157,6 +157,12 @@ in
>          #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
>          # };
>  
> +        # With this option enabled, if you accidentally remove this file you can
> +        # still recover it from
> +        # - /run/current-system/configuration.nix (last one)
> +        # - /nix/var/nix/profiles/system-*/configuration.nix (old versions)
> +        system.copySystemConfiguration = true;

> * configuration can have secrets embedded, in which case it shouldn't be copied to store by default. Or at least warned about that. We care about security.

If the secret is embedded and used, it ends up in the nix store anyway, no?
