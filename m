From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 24 Sep 2019 10:05:54 +0000
Message-ID: <69302.rc327531525@nixpkgs.nixlore.dev>
In-Reply-To: <69302.rc327475667@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev> <69302.rc327475667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#discussion_r327531525
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -903,6 +903,11 @@ in
>          Whether to use DHCP to obtain an IP address and other
>          configuration for all network interfaces that are not manually
>          configured.
> +
> +        Using this option is highly discouraged and also incompatible with

@andir I understood your comment as changing nixos-generate-config, from the conversation I've just had with @fpletz he misunderstood this, so I've added a commit to change nixos-generate-config. It adds `networking.useDHCP = false;` and adds `networking.interfaces.<name>.useDHCP = true;` for all interfaces is `/sys/class/net` except for `lo`. Virtual interfaces should not be present in our install media anyway.
