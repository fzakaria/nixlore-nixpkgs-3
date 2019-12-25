From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Wed, 25 Dec 2019 00:17:34 +0000
Message-ID: <73223.rc361234121@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc361200421@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc361200421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r361234121
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -133,14 +128,16 @@ let
> [...]
> -          group = poolOpts.group;
> +        settings = mapAttrs (name: mkDefault) {
> +          "listen" = poolOpts.socket;
> +          "listen.owner" = poolOpts.user;
> +          "listen.group" = poolOpts.group;
> +          "listen.mode" = "0660";
> +          "user" = poolOpts.user;
> +          "group" = poolOpts.group;

`listen.owner`, `listen.group`, `listen.mode`, `user`, and `group` are all used by the nixos module and will not be used by `phpfpm` anymore. The reason they remain is documentation. If those values aren't there users can be confused what is happening. Tricky because `systemd` is taking care of everything that `phpfpm` used to... but better than leaving users without any idea IMO.
