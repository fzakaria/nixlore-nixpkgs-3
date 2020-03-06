From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix gcc multi line libc-cflags
Date: Fri, 06 Mar 2020 09:36:21 +0000
Message-ID: <81191.rc388799729@nixpkgs.nixlore.dev>
In-Reply-To: <81191.rc388700941@nixpkgs.nixlore.dev>
References: <81191@nixpkgs.nixlore.dev> <81191.rc388700941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81191#discussion_r388799729
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -362,6 +362,10 @@ stdenv.mkDerivation {
>      ''
>  
>      + ''
> +      # There are a few tools (to name one libstdcxx5) which do not work
> +      # well with multi line flags, so make the flags single line again

Done :)
