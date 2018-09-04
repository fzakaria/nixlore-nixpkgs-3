From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NIX_PATH: don't prepend $HOME-based value in session variable, set later
Date: Tue, 04 Sep 2018 20:05:09 +0000
Message-ID: <45400.rc215049064@nixpkgs.nixlore.dev>
In-Reply-To: <45400.rc211462639@nixpkgs.nixlore.dev>
References: <45400@nixpkgs.nixlore.dev> <45400.rc211462639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45400#discussion_r215049064
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -446,6 +445,8 @@ in
>          if [ "$USER" != root -o ! -w /nix/var/nix/db ]; then
>              export NIX_REMOTE=daemon
>          fi
> +      '' + ''
> +        export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"

I think adding a `test -e` here would also fix #40165.

We should probably either get this into 18.09 or revert https://github.com/NixOS/nixpkgs/pull/38351, this is going to cause a bunch of confusion otherwise.
