From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Mon, 26 Aug 2019 11:20:56 +0000
Message-ID: <67475.rc317559398@nixpkgs.nixlore.dev>
In-Reply-To: <67475.rc317471334@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev> <67475.rc317471334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#discussion_r317559398
X-GitHub-Login: infinisil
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

I'd like for this to be `true` and uncommented because there's no harm in doing so, the worst thing it can do is increase the closure size a bit, but the benefit it provides will be appreciated by a lot. If problems like the one with nixops wouldn't exist I'd make this option's `default = true;`; changing the default here is the next best thing we can do.
