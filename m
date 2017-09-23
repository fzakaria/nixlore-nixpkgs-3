From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Sat, 23 Sep 2017 14:21:59 +0000
Message-ID: <28033.rc140634609@nixpkgs.nixlore.dev>
In-Reply-To: <28033.rc131835200@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev> <28033.rc131835200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#discussion_r140634609
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -349,7 +349,7 @@ stdenv.mkDerivation ({
>  
>      env = stdenv.mkDerivation {
>        name = "interactive-${pname}-${version}-environment";
> -      nativeBuildInputs = [ ghcEnv systemBuildInputs ]
> +      nativeBuildInputs = [ ghcEnv systemBuildInputs nativeBuildInputs ]

You can't pass it anywhere. The best we can do is to create a convenient macro / alias / shell function that users of the environment can use to refer to those flags when invoking `stack` or `cabal` or `tinc` or whatever it is they are invoking.
