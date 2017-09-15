From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Fri, 15 Sep 2017 07:22:41 +0000
Message-ID: <29295.rc139079802@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc139070026@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc139070026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139079802
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -49,6 +49,30 @@ in
> [...]
> +        '';
> +      };
> +
> +      extraGitoliteRc = mkOption {
> +        type = types.lines;
> +        default = "";
> +        example = literalExample ''
> +          push( @{$RC{ENABLE}}, 'Kindergarten' );

Done. Also added some more helpful examples.
