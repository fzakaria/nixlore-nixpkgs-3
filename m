From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: refactor module
Date: Thu, 15 Dec 2016 10:18:32 +0000
Message-ID: <21149.rc92580200@nixpkgs.nixlore.dev>
In-Reply-To: <21149.patch.353be2c1c88f@nixpkgs.nixlore.dev>
References: <21149@nixpkgs.nixlore.dev> <21149.patch.353be2c1c88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21149#discussion_r92580200
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -1,76 +1,68 @@
> [...]
> -        '';
> +    in {
> +      ###### interface
> +      options = {
> +        services.${variant} = {
> +          enable = mkEnableOption "BIRD Internet Routing Daemon";
> +          config = mkOption {
> +            type = types.string;

Maybe use `lines` here? Or is `string` merge semantics desirable here?
