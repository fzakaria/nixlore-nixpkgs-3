From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NIX_PATH: don't prepend $HOME-based value in session variable, set later
Date: Sun, 30 Sep 2018 00:28:42 +0000
Message-ID: <45400.rc221443324@nixpkgs.nixlore.dev>
In-Reply-To: <45400.rc211462639@nixpkgs.nixlore.dev>
References: <45400@nixpkgs.nixlore.dev> <45400.rc211462639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45400#discussion_r221443324
X-GitHub-Login: grahamc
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

Unfortunately this means the user needs to log out before the NIX_PATH gets updated after they add their first channel, but this is an improvement.
