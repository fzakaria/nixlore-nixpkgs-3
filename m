From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 27 Nov 2017 13:01:04 +0000
Message-ID: <29396.rc153189442@nixpkgs.nixlore.dev>
In-Reply-To: <29396.rc153135159@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.rc153135159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r153189442
X-GitHub-Login: vcunat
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

@Ericson2314: right, I don't think there's a better way than this ATM.  There certainly wasn't when multi-output stdenv was done (years ago), and I haven't seen any use case up to now.  If more of them appear, we can design some kind of API.
