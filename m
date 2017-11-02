From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Thu, 02 Nov 2017 19:03:33 +0000
Message-ID: <31110.rc148631071@nixpkgs.nixlore.dev>
In-Reply-To: <31110.rc148546662@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev> <31110.rc148546662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#discussion_r148631071
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "linux";
> +    rev = "${version}";
> +    sha256 = "1kzbbaqmzgvfls1v9jir2ck9vcdd774mq474vhr5x6dqjnnb5kg9";
> +  };
> +
> +  kernelPatches = args.kernelPatches;
> +
> +  features.iwlwifi = true;

Thanks. I wrote this several months ago and didn't catch the change.
