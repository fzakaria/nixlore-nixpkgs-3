From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 13:02:41 +0000
Message-ID: <61945.rc287349206@nixpkgs.nixlore.dev>
In-Reply-To: <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287349206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,241 @@ let
> [...]
> +      '';
> +    };
>  
> -  ###### interface
> +    hostName = mkOption {
> +      type = types.str;
> +      default = config.networking.hostName;
> +      defaultText = "config.networking.hostName";

You can use `literalExample "config.networking.hostName"` in order for it not to render as a string, but the literal expression in the manual.
