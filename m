From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Mon, 31 Oct 2016 17:52:26 +0000
Message-ID: <19940.rc85794539@nixpkgs.nixlore.dev>
In-Reply-To: <19940.patch.09198c525169@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.patch.09198c525169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85794539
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

What the hell is pkgs doing here?!
