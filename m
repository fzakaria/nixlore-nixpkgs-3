From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: lazy load aware install
Date: Sun, 10 Dec 2017 12:34:27 +0000
Message-ID: <32539.rc155946304@nixpkgs.nixlore.dev>
In-Reply-To: <32539.patch.f79d69113e42@nixpkgs.nixlore.dev>
References: <32539@nixpkgs.nixlore.dev> <32539.patch.f79d69113e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32539#discussion_r155946304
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

Completions do not start with `_`, see `ls /run/current-system/sw/share/bash-completion/completions`.
