From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Tue, 11 Apr 2017 14:59:23 +0000
Message-ID: <24772.rc110925717@nixpkgs.nixlore.dev>
In-Reply-To: <24772.patch.2b6ee96841cc@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev> <24772.patch.2b6ee96841cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#discussion_r110925717
X-GitHub-Login: nbp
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

Most people don't read the code, they copy working examples.  I think this deserve a proper `builtins.trace` message when used, to at least warn the user that uses of this argument are deprecated.

I will also note that using a new name for a deprecated feature is weird. Rename it to `pkgs_i686`.
