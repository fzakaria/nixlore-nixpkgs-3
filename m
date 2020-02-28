From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix gcc multi line libc-cflags
Date: Fri, 28 Feb 2020 12:44:01 +0000
Message-ID: <81191.rc385675386@nixpkgs.nixlore.dev>
In-Reply-To: <81191.patch.80729b6787df@nixpkgs.nixlore.dev>
References: <81191@nixpkgs.nixlore.dev> <81191.patch.80729b6787df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81191#discussion_r385675386
X-GitHub-Login: orivej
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

OK. This can also be done without mv: `substituteInPlace $out/nix-support/libc-cflags --replace $'\n' ' '`.
