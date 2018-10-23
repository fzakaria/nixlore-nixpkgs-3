From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Tue, 23 Oct 2018 21:19:18 +0000
Message-ID: <48916.rc227568632@nixpkgs.nixlore.dev>
In-Reply-To: <48916.rc227558790@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.rc227558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227568632
X-GitHub-Login: xeji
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

I wouldn't care at this point. It's called beta for a reason, so users should expect it to break. 
`sway-beta` shouldn't be backported to 18.09 anyway. But it might eventually end up in 19.03 unless sway 1.0.0 is released first... 
@primeos what do you think?
