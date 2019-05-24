From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 15:45:51 +0000
Message-ID: <61945.rc287417121@nixpkgs.nixlore.dev>
In-Reply-To: <61945.rc287349206@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.rc287349206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287417121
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

Yeah I also thought `literalExamples` was just for examples, and clearly that would be intended from its name. But upon checking, it seems to work for `defaultText` as well, and makes the manual look more correct with this. Feel free to add or not
