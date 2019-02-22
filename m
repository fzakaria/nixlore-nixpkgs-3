From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Fri, 22 Feb 2019 06:37:47 +0000
Message-ID: <56167.rc259226566@nixpkgs.nixlore.dev>
In-Reply-To: <56167.rc259138175@nixpkgs.nixlore.dev>
References: <56167@nixpkgs.nixlore.dev> <56167.rc259138175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167#discussion_r259226566
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -31,6 +31,10 @@ with lib;
>    # there is no power management backend such as upower).
>    powerManagement.enable = true;
>  
> +  # Enable sound in graphical iso's.
> +  hardware.pulseaudio.enable = true;
> +  hardware.pulseaudio.systemWide = true; # Needed since we run plasma as root.

@worldofpeace May be worth to try to pick that one up again right after the branch-off for 19.03? :-)
