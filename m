From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdns-recursor: implement a `settings` option
Date: Tue, 27 Aug 2019 12:17:39 +0000
Message-ID: <67251.rc318046544@nixpkgs.nixlore.dev>
In-Reply-To: <67251.rc317611742@nixpkgs.nixlore.dev>
References: <67251@nixpkgs.nixlore.dev> <67251.rc317611742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67251#discussion_r318046544
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -117,17 +119,53 @@ in {
> [...]
> +        <link xlink:href="https://doc.powerdns.com/recursor/lua-config/index.html"/>.
>        '';
>      };
>    };
> 
>    config = mkIf cfg.enable {
> 
> +    services.pdns-recursor.settings = mkDefaultAttrs {

You're right, but at the same time It won't be great to have users need an `mkForce` to change settings and raising the priority of only some options seems arbitrary. I also thought about a warning like "you are directly using `settings.lua-config` do you know of `luaConfig`?" but this is probably an even greater annoyance: it will comes up on every build.
I'd like to keep it this way if it's ok for you.
