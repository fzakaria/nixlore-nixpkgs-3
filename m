From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Wed, 12 Apr 2017 00:58:49 +0000
Message-ID: <24772.rc111046723@nixpkgs.nixlore.dev>
In-Reply-To: <24772.rc110925717@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev> <24772.rc110925717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#discussion_r111046723
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -97,6 +99,8 @@ in
>    };
>  
>    config = {
> -    _module.args.pkgs = import ../../.. config.nixpkgs;
> +    _module.args.pkgs = _pkgs;
> +    # DEPRECATED
> +    _module.args.pkgs-i686 = _pkgs.pkgs-i686;

I dropped the change that deprecated this argument.  It wasn't as simple as putting a trace here, because the attribute set seems to be evaluated and merged even if it's not used in any modules.
