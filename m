From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Tue, 23 Oct 2018 21:12:53 +0000
Message-ID: <48916.rc227566588@nixpkgs.nixlore.dev>
In-Reply-To: <48916.rc227558790@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.rc227558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227566588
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

@xeji seems simpler, yes, I'd be fine with it. Are we worried about introducing sway-beta and then removing it weeks later, from a deprecation, backward-compat standpoint? Maybe we don't care since none of this is likely to slip into 18.09 in this form?
