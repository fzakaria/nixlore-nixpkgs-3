From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 14:21:37 +0000
Message-ID: <61945.rc287381658@nixpkgs.nixlore.dev>
In-Reply-To: <61945.rc287349206@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.rc287349206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287381658
X-GitHub-Login: WilliButz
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

@Infinisil isn't `literalExample` just for examples? I'm setting the defaultText for the option here because I want to avoid having the manual rebuilt for changing hostnames. I'm not sure how you meant that :)
