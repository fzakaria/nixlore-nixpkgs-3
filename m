From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Mon, 31 Oct 2016 18:16:06 +0000
Message-ID: <19940.rc85799837@nixpkgs.nixlore.dev>
In-Reply-To: <19940.rc85794539@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.rc85794539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85799837
X-GitHub-Login: Ericson2314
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

Its been there all along, ~~but I remove it in this PR~~ a follow up PR. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L74 and your original https://github.com/NixOS/nixpkgs/commit/ad317834053983e1bf3b61f58c923ca48a0dd2d7 .
