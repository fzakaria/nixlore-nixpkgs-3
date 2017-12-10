From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: lazy load aware install
Date: Sun, 10 Dec 2017 12:49:27 +0000
Message-ID: <32539.rc155946658@nixpkgs.nixlore.dev>
In-Reply-To: <32539.rc155946304@nixpkgs.nixlore.dev>
References: <32539@nixpkgs.nixlore.dev> <32539.rc155946304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32539#discussion_r155946658
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-bash-completions/default.nix b/pkgs/shells/nix-bash-completions/default.nix
> @@ -11,9 +11,21 @@ stdenv.mkDerivation rec {
> [...]
> +    commands=(nix-build nix-shell nix-env nix-store
> +        nix-channel nix-copy-closure nix-hash nix-collect-garbage
> +        nix-instantiate nix-install-package nix-prefetch-url nix-push
> +        nixos-rebuild nixos-install nixos-version
> +        nixos-container nixos-generate-config nixos-build-vms
> +        nixops)
> +    for c in ''${commands[*]}; do
> +      ln -s _nix _$c

Ah, they may start with `_` (https://github.com/scop/bash-completion/blob/fbd52a5e31747beb4974da97b9d3ed4f6ceb7a61/bash_completion#L2032), but on my system none does.
