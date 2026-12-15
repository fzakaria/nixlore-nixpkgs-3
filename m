From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Tue, 15 Dec 2026 18:57:25 +0000
Message-ID: <570813.rc4935031597@nixpkgs.nixlore.dev>
In-Reply-To: <570813.rc4589096717@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev> <570813.rc4589096717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#discussion_r4935031597
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -123,6 +123,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    local flagsArray=(
> +        ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
> +        SHELL="$SHELL"
> +    )
> +    concatTo flagsArray makeFlags buildFlags
> +    echoCmd 'build flags' "''${flagsArray[@]}";
> +    make ''${makefile:+-f $makefile} "''${flagsArray[@]}" configure
> +  '';

@philiptaron I think I've made the change you've suggested; I'd appreciate you taking another look if you get the chance.
