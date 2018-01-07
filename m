From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use perl-cross to enable cross-compilation (native build unchanged)
Date: Sun, 07 Jan 2018 22:34:04 +0000
Message-ID: <33578.rc160062716@nixpkgs.nixlore.dev>
In-Reply-To: <33578.rc160059311@nixpkgs.nixlore.dev>
References: <33578@nixpkgs.nixlore.dev> <33578.rc160059311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33578#discussion_r160062716
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6762,7 +6762,11 @@ with pkgs;
> [...]
>    ocropus = callPackage ../applications/misc/ocropus { };
>  
> -  inherit (callPackages ../development/interpreters/perl {}) perl perl522 perl524 perl526;
> +  inherit (
> +    if stdenv.buildPlatform == stdenv.hostPlatform
> +    then (callPackages ../development/interpreters/perl {})
> +    else (callPackages ../development/interpreters/perl-cross {})
> +  ) perl perl522 perl524 perl526;

I like the idea of merging them, and just pushed fixes that get this working by (among other minor fixes) grabbing most of the existing expression.

I don't think using it by default will go over well-- I thought this came up before but can't find the discussion now...

Of course it would be convenient if we could use the same for both!
