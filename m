From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Wed, 08 Jan 2020 17:12:20 +0000
Message-ID: <77252.rc364344610@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc364049032@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc364049032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r364344610
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,54 @@
> [...]
> +    config = mkOption {
> +      default = "";
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

This seems really neat. I don't suppose there is an example anywhere of transforming these settings into a TOML configuration file? I would like to do this properly, but unfortunately I am pretty new to Nix and don't understand a lot of the intricacies of the language as of yet. An example would help greatly.
