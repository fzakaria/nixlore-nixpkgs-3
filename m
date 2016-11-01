From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Tue, 01 Nov 2016 16:07:39 +0000
Message-ID: <19940.rc85960894@nixpkgs.nixlore.dev>
In-Reply-To: <19940.rc85794539@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.rc85794539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85960894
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

@nbp So yeah, my hope is to get this one merged as is, as multiple people have reviewed it positively, and your only complaint is procedural. Then the next one sets up cross-compiling correctly, but its probably still broken in practice (it's subtly broken already). Finally using @DavidEGrayson's and @vcunat's good work atop my foundation, we can actually fix cross-compiling.
