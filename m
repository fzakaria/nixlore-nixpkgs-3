From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:39:19 +0000
Message-ID: <50891.rc447513146@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447383104@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447383104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447513146
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +        GID = "${toString config.users.groups.tinydns.gid}";
> +        AXFR_JOBS = "2"; # Number of concurrent zone transfers to secondary servers.
> +      };
> +      path = with pkgs; [ coreutils djbdns ];
> +      serviceConfig = {
> +        # Drops privileges and chroots to ROOT by itself
> +        ExecStart = "${getBin pkgs.djbdns}/bin/tinydns";
> +        LimitDATA = mkDefault "40000000";

For tinydns, I know that this is a good working minimum. In case you do something funny with your zone transfers (run larger scripts or other sanity checking programs), you might need more memory.
