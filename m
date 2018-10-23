From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Tue, 23 Oct 2018 20:53:37 +0000
Message-ID: <48916.rc227560071@nixpkgs.nixlore.dev>
In-Reply-To: <48916.rc227558790@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.rc227558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227560071
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -4,82 +4,30 @@ with lib;
> [...]
> -      example = literalExample ''
> -        with pkgs; [
> -          i3lock light termite
> -        ]
> -      '';
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.sway-beta;

I think that makes sense. Should I do a "split" module sort of thing where I keep the setcap wrapper unless `programs.sway.beta = true` or something?
