From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 21:53:20 +0000
Message-ID: <66978.rc325402438@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325402438
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,90 @@
> [...]
> +        export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
> +        userData=$(mktemp)
> +        curl -fsSL --output $userData http://169.254.169.254/metadata/v1/user-data
> +        if [[ -s $userData ]]; then
> +          # If the user-data looks like it could be a nix expression,
> +          # copy it over. Also, look for a magic three-hash comment and set
> +          # that as the channel.
> +          if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then

I recommend using `nix-instantiate --parse` to detect Nix expressions
