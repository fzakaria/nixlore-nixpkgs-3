From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 14:24:13 +0000
Message-ID: <43282.rc207738341@nixpkgs.nixlore.dev>
In-Reply-To: <43282.patch.1922b43b7ed6@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev> <43282.patch.1922b43b7ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#discussion_r207738341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/nix-zsh-completions/default.nix b/pkgs/shells/zsh/nix-zsh-completions/default.nix
> @@ -15,15 +15,20 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/zsh/site-functions
> +    runHook preInstall
> +
> +    mkdir -p $out/share/zsh/{site-functions,plugins/nix}
>      cp _* $out/share/zsh/site-functions
> +    cp *.zsh $out/share/zsh/plugins/nix
> +
> +    runHook postInstall

As previously mentioned, don't run these hooks manually here (for both derivations).
