From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix gcc multi line libc-cflags
Date: Wed, 04 Mar 2020 12:31:24 +0000
Message-ID: <81191.rc387635785@nixpkgs.nixlore.dev>
In-Reply-To: <81191.rc385675386@nixpkgs.nixlore.dev>
References: <81191@nixpkgs.nixlore.dev> <81191.rc385675386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81191#discussion_r387635785
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -362,6 +362,11 @@ stdenv.mkDerivation {
>      ''
> 
>      + ''
> +      # There are a few tools (to name one libstdcxx5) which do not work
> +      # well with multi line flags, so make the flags single line again
> +      tr '\n' ' ' < $out/nix-support/libc-cflags > $out/nix-support/libc-cflags-one
> +      mv $out/nix-support/libc-cflags-one $out/nix-support/libc-cflags

I missed this, its the nicer solution
