From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 01 Feb 2017 22:58:30 +0000
Message-ID: <21268.rc99017925@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc98373762@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc98373762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r99017925
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -65,7 +65,7 @@ let
>    splicedPackages =
>      if actuallySplice
>      then splicer defaultBuildScope defaultRunScope
> -    else pkgs // pkgs.xorg;
> +    else import ./build-wrappers.nix pkgs // pkgs.xorg;

I don't understand what you want to do, what invariant are you trying to maintain?

I just discovered that `pkgs.buildPackages` today, where can I read more about it.  I don't see where the attribute is being defined.
