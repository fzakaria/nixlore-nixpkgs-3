From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 27 Nov 2017 08:54:42 +0000
Message-ID: <29396.rc153135159@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.cebe1b4c08b1@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.cebe1b4c08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r153135159
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
> @@ -37,10 +38,16 @@ stdenv.mkDerivation {
> [...]
>  
> -    # FIXME: this will give us incorrect man pages for bits of cctools
> -    ln -s ${binutils-raw.out}/share $out/share
> +    ln -s ${binutils-raw.bintools.out}/share $out/share
>  
>      ln -s ${cctools}/libexec $out/libexec
> +
> +    mkdir -p "info/nix-support" "man/nix-support"

@vcunat there's no nix-level way to do per-output propgated deps, right?
