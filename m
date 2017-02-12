From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall: Add support for arbitrary rules for input, output and forward
Date: Sun, 12 Feb 2017 00:29:32 +0000
Message-ID: <12940.rc100680273@nixpkgs.nixlore.dev>
In-Reply-To: <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
References: <12940@nixpkgs.nixlore.dev> <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12940#discussion_r100680273
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -135,18 +159,102 @@ let
> [...]
> +    ip46tables -N nixos-fw-forward
> +
> +    ip46tables -N __invalid_chain__
> +
> +    # Accept packets from established or related connections.
> +    ip46tables -A nixos-fw-input -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept
> +    ip46tables -A nixos-fw-forward -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept
> +    ip46tables -A nixos-fw-output -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept

I wouldn't touch forward by default (probably set the policy to `DROP` - but that could break some setups).

I assume new connections are handled below, if not we need the connection state `NEW` as well.
