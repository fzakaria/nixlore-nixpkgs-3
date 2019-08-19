From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Mon, 19 Aug 2019 06:59:42 +0000
Message-ID: <56430.c522439473@nixpkgs.nixlore.dev>
In-Reply-To: <56430@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#issuecomment-522439473
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying this out now.
> 
> What do you think about:
> 
> ```diff
> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> index 8ca07d755f0..a98716536d6 100644
> --- a/nixos/modules/services/development/guix.nix
> +++ b/nixos/modules/services/development/guix.nix
> @@ -31,6 +31,7 @@ in {
>    };
>  
>    config = mkIf (cfg.enable) {
> +    environment.systemPackages = [ cfg.package ];
>  
>      users = {
>        extraUsers = lib.fold (a: b: a // b) {} (builtins.map buildGuixUser (lib.range 1 10));
> ```

We did that to begin. Which causes some problems (see https://github.com/NixOS/nixpkgs/pull/56430#discussion_r280992074).

Idea is to always just use the version of `guix` that is in `/gnu/store` (and not `/nix/store`).

The git history of this is lost as I rebased and squashed the commits (in anticipation of merge). That was slightly stupid of me. Sorry.
