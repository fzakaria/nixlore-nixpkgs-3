From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 29 Jul 2018 21:08:31 +0000
Message-ID: <43282.rc205987126@nixpkgs.nixlore.dev>
In-Reply-To: <43282.patch.1922b43b7ed6@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev> <43282.patch.1922b43b7ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#discussion_r205987126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/nix-zsh-completions/default.nix b/pkgs/shells/zsh/nix-zsh-completions/default.nix
> @@ -14,16 +14,26 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  installPhase = ''
> -    mkdir -p $out/share/zsh/site-functions
> -    cp _* $out/share/zsh/site-functions
> +  installPhase = let
> +    pluginDir = if ohMyZsh then "plugins/nix" else "share/zsh/site-functions";
> +    compDir   = if ohMyZsh then "completions" else "share/zsh/site-functions";

Is this way of packaging ohMyZsh plugins documented somewhere? I can't find anything else in nixpkgs using this, and it feels like that shouldn't be part of the package declaration, but rather of the code that wants to use the package (by wrapping the paths how ohmyzsh expects them or so).
