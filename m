From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Adds patch for fixing wifi on raspberry pi
Date: Wed, 09 Jan 2019 09:43:43 +0000
Message-ID: <53694.rc246315399@nixpkgs.nixlore.dev>
In-Reply-To: <53694.patch.a90fc6d3ef80@nixpkgs.nixlore.dev>
References: <53694@nixpkgs.nixlore.dev> <53694.patch.a90fc6d3ef80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53694#discussion_r246315399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -68,4 +68,9 @@ rec {
>        sha256 = "0bp4jryihg1y2sl8zlj6w7vvnxj0kmb6xdy42hpvdv43kb6ngiaq";
>      };
>    };
> +
> +  raspberry_pi_wifi_fix = rec {
> +    name = "raspberry-pi-wifi-fix";
> +    patch = ./raspberry-pi-wifi-fix.patch;

Can you pull from here? I don't see the patch in master so I assume it is still in some other branch:

https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/730522ae76aa57b89fa317c5084613d3d50cf3b8/core/linux-aarch64/0005-mmc-sdhci-iproc-handle-mmc_of_parse-errors-during-pr.patch

It was acked by a kernel maintainer so.
