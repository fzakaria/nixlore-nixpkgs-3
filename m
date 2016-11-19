From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Sat, 19 Nov 2016 04:44:12 +0000
Message-ID: <20490.c261693283@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261693283
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it up like so:

`nix  security.grsecurity.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;`

Hmm. `zgrep CONFIG_GRKERNSEC= /proc/config.gz` says nothing. I could have sworn I've had PaX errors since last boot...
