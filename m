From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Tue, 19 Jul 2022 16:22:54 +0000
Message-ID: <80984.c1189298669@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1189298669
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find this test case (both master and this PR) fails since [cf9ac2b544aca2b5af5cf1650aafefc88605c95f ](https://github.com/NixOS/nixpkgs/commit/cf9ac2b544aca2b5af5cf1650aafefc88605c95f), with the error message "chain MINIUPNPD not found". Flipping nftablesCompat in pkgs/os-specific/linux/iptables/default.nix back to false resolves the issue.

Have you tried updating miniupnpd? It looks like miniupnpd has multiple backends in new versions: 
https://packages.debian.org/source/buster/miniupnpd
https://packages.debian.org/source/bullseye/miniupnpd
