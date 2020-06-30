From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:40:58 +0000
Message-ID: <50891.rc447514315@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447383641@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447383641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447514315
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +        AXFR_JOBS = "2"; # Number of concurrent zone transfers to secondary servers.
> +      };
> +      path = with pkgs; [ coreutils djbdns ];
> +      serviceConfig = {
> +        # Drops privileges and chroots to ROOT by itself
> +        ExecStart = "${getBin pkgs.djbdns}/bin/tinydns";
> +        LimitDATA = mkDefault "40000000";
> +        RestartSec = 1;

No it's not. The default value was just needlessly slow and there's no point in losing 1000 requests just because your server sleeps for 5 seconds (I believe that's the default).
