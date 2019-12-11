From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 15:42:14 +0000
Message-ID: <53843.rc356671885@nixpkgs.nixlore.dev>
In-Reply-To: <53843.rc356299972@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.rc356299972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356671885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -81,9 +81,7 @@ in
>  
>      services.xserver.displayManager.lightdm.greeters.pantheon.enable = mkDefault true;
>  
> -    # If not set manually Pantheon session cannot be started
> -    # Known issue of https://github.com/NixOS/nixpkgs/pull/43992
> -    services.xserver.desktopManager.default = mkForce "pantheon";
> +    services.xserver.displayManager.defaultSession = "pantheon";

Hmm, I removed it in one of the reverted commits.
