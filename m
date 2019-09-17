From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 21:59:17 +0000
Message-ID: <66978.rc325404450@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325404450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,90 @@
> [...]
> +        export HOME=/root
> +        export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
> +        userData=$(mktemp)
> +        curl -fsSL --output $userData http://169.254.169.254/metadata/v1/user-data
> +        if [[ -s $userData ]]; then
> +          # If the user-data looks like it could be a nix expression,
> +          # copy it over. Also, look for a magic three-hash comment and set
> +          # that as the channel.

How about doing something like `nix-instantiate --eval '<nixpkgs/nixos>' -A config.system.stateVersion` to find the desired channel too?
