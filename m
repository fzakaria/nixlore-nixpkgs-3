From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use perl-cross to enable cross-compilation (native build unchanged)
Date: Sun, 07 Jan 2018 20:26:40 +0000
Message-ID: <33578.rc160059311@nixpkgs.nixlore.dev>
In-Reply-To: <33578@nixpkgs.nixlore.dev>
References: <33578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33578#discussion_r160059311
X-GitHub-Login: bjornfor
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

Is it too bold to make the perl-cross build system overlay the default build environment for native too? (In any case, it can wait, I'm just curious.)
