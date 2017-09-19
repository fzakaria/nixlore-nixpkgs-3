From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Tue, 19 Sep 2017 18:57:34 +0000
Message-ID: <28033.rc139785076@nixpkgs.nixlore.dev>
In-Reply-To: <28033.rc131835200@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev> <28033.rc131835200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#discussion_r139785076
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

nix-shell configures gcc-wrapper magic to find those libraries without an explicit search path. Therefore, the build setup is broken once you leave that shell environment. When you pass --extra-{include,lib}-dir, however, then the configured build works fine inside and outside of the nix-shell environment.
