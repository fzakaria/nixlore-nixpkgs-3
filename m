From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 16:11:28 +0000
Message-ID: <56922.rc263015015@nixpkgs.nixlore.dev>
In-Reply-To: <56922.rc262953872@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.rc262953872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r263015015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,94 @@
> [...]
> +        description = ''
> +          List of additional command line paramters for knotd
> +        '';
> +      };
> +
> +      extraConfig = mkOption {
> +        type = types.lines;
> +        default = false;

Knot seems to be fine with an empty config, so if that is sufficient to enable the service I'd stick with `""`.
