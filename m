From: "nc6" <nc6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 15:45:24 +0000
Message-ID: <27209.rc134266807@nixpkgs.nixlore.dev>
In-Reply-To: <27209.rc134228797@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.rc134228797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134266807
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/2f8cd14fe909a377b3e084a4f2ded83a0e6d44dd; sha256 = "06zvlgcf50ab58bw6yw3krn45dsmhg4cmlz4nqff8k4z1f1bj01v"; })
>    ] ++ stdenv.lib.optional stdenv.isLinux ./ghc-no-madv-free.patch;
>  
> -  buildInputs = [ ghc perl hscolour sphinx];
> +  buildInputs = [ ghc perl (stdenv.lib.getBin hscolour) sphinx];

I've re-ordered the outputs now as per your other suggestion, so this may work. But I think it doesn't hurt to just ask for the `bin` output anyway, so will leave this here.
