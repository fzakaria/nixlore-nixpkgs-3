From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install google-chrome (404).
Date: Wed, 16 Aug 2017 18:15:43 +0000
Message-ID: <25880.c322855573@nixpkgs.nixlore.dev>
In-Reply-To: <25880@nixpkgs.nixlore.dev>
References: <25880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-322855573
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles - you can port it yourself. I have both the unstable and stable channels on my system root:

    $ sudo nix-channel --list
    nixos https://nixos.org/channels/nixos-17.03
    nixos-unstable https://nixos.org/channels/nixos-unstable

and the following in my `configuration.nix`:

    nixpkgs.config =
    {
        # Allow proprietary packages
        allowUnfree = true;

        # Create an alias for the unstable channel
        packageOverrides = pkgs:
        {
            unstable = import <nixos-unstable>
                {
                    # pass the nixpkgs config to the unstable alias
                    # to ensure `allowUnfree = true;` is propagated:
                    config = config.nixpkgs.config;
                };
        };
    };

which allows you to switch particular packages to the unstable channel:

    environment =
    {
        systemPackages =
            with pkgs;
            [
                ddate
                devilspie2
                evince
                unstable.google-chrome
                ...
                zsh
	    ];
    };
