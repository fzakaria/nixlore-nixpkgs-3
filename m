From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 14:27:11 +0000
Message-ID: <58464.rc276269214@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276269214
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,63 @@
> [...]
> +      restartIfChanged = false;
> +      path = [ pkgs.curl pkgs.gnused pkgs.gnugrep pkgs.systemd config.nix.package config.system.build.nixos-rebuild ];
> +      script = ''
> +        set -e
> +        echo "attempting to fetch configuration from Digital Ocean user data..."
> +        export HOME=/root
> +        export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
> +        userData=$(mktemp)

I copied this from the Amazon init module and changed obvious things, but I haven't tested it yet.
