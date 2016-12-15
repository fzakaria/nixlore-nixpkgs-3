From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: refactor module
Date: Thu, 15 Dec 2016 10:37:07 +0000
Message-ID: <21149.rc92583410@nixpkgs.nixlore.dev>
In-Reply-To: <21149.rc92580200@nixpkgs.nixlore.dev>
References: <21149@nixpkgs.nixlore.dev> <21149.rc92580200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21149#discussion_r92583410
X-GitHub-Login: Mic92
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

the grammar would allow both, but `lines` is the saver choice.
