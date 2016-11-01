From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Tue, 01 Nov 2016 15:56:26 +0000
Message-ID: <19940.rc85958317@nixpkgs.nixlore.dev>
In-Reply-To: <19940.rc85794539@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.rc85794539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85958317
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

@nbp stdenvCross ultimately needs an additional bootstrapping phase. I make this change in my follow-up PR https://github.com/NixOS/nixpkgs/pull/15043, in particular https://github.com/NixOS/nixpkgs/pull/15043/commits/6e4e6d526856562286b19042b4a603f22abe64fa
