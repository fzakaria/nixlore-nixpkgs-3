From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdns-recursor: implement a `settings` option
Date: Mon, 26 Aug 2019 13:49:06 +0000
Message-ID: <67251.rc317611742@nixpkgs.nixlore.dev>
In-Reply-To: <67251.patch.0e0a533d9a18@nixpkgs.nixlore.dev>
References: <67251@nixpkgs.nixlore.dev> <67251.patch.0e0a533d9a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67251#discussion_r317611742
X-GitHub-Login: infinisil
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

You probably shouldn't use `mkDefault` for `lua-config-file`, because the user shouldn't this easily be able to override the text in `luaConfig`. I'd also suggest the `settings` option to have a different example because of that
