From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Sun, 22 Sep 2019 02:22:50 +0000
Message-ID: <66978.rc326880548@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325404450@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325404450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r326880548
X-GitHub-Login: arcnmx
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

I'm a bit wary of making significant changes to the logic here, and it comes straight from [other modules](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-init.nix#L4-L41). I guess ideally there should some be some common module or place for this to go where cleanup can be applied to nixos on all relevant cloud providers?
