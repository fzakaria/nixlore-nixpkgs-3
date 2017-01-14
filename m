From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:42:32 +0000
Message-ID: <21268.rc96104418@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96100171@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96104418
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -57,12 +57,18 @@ stageFuns: let
> [...]
> +        __bootPackages = finalSoFar;
> +      };
>      };
> -    args' = args // { inherit stdenv; };
> -  in
> -    (if args.__raw or false then lib.id else allPackages) args';
> +    self =
> +      if args.__raw or false

:+1:
