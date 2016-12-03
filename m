From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Sat, 03 Dec 2016 05:56:52 +0000
Message-ID: <19663.rc90751671@nixpkgs.nixlore.dev>
In-Reply-To: <19663.rc89950669@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev> <19663.rc89950669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#discussion_r90751671
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
> @@ -0,0 +1,63 @@
> [...]
> +    environment.systemPackages = [ pkg ];
> +  };
> +
> +in
> +
> +{
> +  options.services.xserver.windowManager = {
> +    sway = swayOption "sway";

Please do so, that will improve the readability and maintainability of the module.
For the record, i3 module was simplified in #20385.
