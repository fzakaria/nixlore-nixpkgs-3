From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 13:15:49 +0000
Message-ID: <27209.rc134228797@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.8c642d593790@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.8c642d593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134228797
X-GitHub-Login: dezgeg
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

Hmm. Typically the way output propagation done by the stdenv multiple-outputs code works is that bringing the `dev` output to scope also brings `bin`.

E.g. `curl` has:
````
outputs = [ "bin" "dev" "out" "man" "devdoc" ];
````
but still adding `curl` to `buildInputs` adds the `curl` binary to PATH.

With that said, of course only adding `bin` might reduce the build-time dependency closure significantly, so it's sometimes worth it.
