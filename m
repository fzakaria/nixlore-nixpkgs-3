From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:15:39 +0000
Message-ID: <21268.rc96103042@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96100171@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103042
X-GitHub-Login: Ericson2314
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

In practice `__raw` is early ad-hoc `rec { .. }`. They usually just `import` rather than `callPackage`. Going forward I wonder if we can provide more structure to those bootstrapping stages, for now this is the quickest way to keep things working.
