From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Tue, 01 Nov 2016 15:46:46 +0000
Message-ID: <19940.rc85956152@nixpkgs.nixlore.dev>
In-Reply-To: <19940.rc85794539@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.rc85794539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85956152
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -57,24 +56,36 @@ let
> [...]
>    trivialBuilders = self: super:
> -    (import ../build-support/trivial-builders.nix {
> +    import ../build-support/trivial-builders.nix {
>        inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.xorg) lndir;
> -    });
> +    };
>  
> -  stdenvDefault = self: super: (import ./stdenv.nix topLevelArguments) {} pkgs;

Using `pkgs` here, whatever it is named is a terrible choice, as `stdenvCross` which depends on it rely on the fix-point result and can cause much more trouble.  I would prefer if we could replace this `pkgs` by either `self` or `super`.
