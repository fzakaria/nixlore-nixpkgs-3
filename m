From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix gcc multi line libc-cflags
Date: Fri, 06 Mar 2020 03:50:38 +0000
Message-ID: <81191.rc388700941@nixpkgs.nixlore.dev>
In-Reply-To: <81191.patch.80729b6787df@nixpkgs.nixlore.dev>
References: <81191@nixpkgs.nixlore.dev> <81191.patch.80729b6787df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81191#discussion_r388700941
X-GitHub-Login: Ericson2314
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

Can we move the comment outside of the string so that it doesn't effect the derivation hash?
