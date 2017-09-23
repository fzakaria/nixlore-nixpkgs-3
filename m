From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Sat, 23 Sep 2017 23:04:25 +0000
Message-ID: <28033.rc140643553@nixpkgs.nixlore.dev>
In-Reply-To: <28033.rc131835200@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev> <28033.rc131835200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#discussion_r140643553
X-GitHub-Login: Profpatsch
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

In my opinion these workarounds are required because of the flawed requirement that everything has to work outside of a nix shell after it is configured.
Naturally this breaks most workflows from the get-go.
