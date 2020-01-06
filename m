From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd: Failed to set DNS configuration
Date: Mon, 06 Jan 2020 14:56:51 +0000
Message-ID: <76969.c571168846@nixpkgs.nixlore.dev>
In-Reply-To: <76969@nixpkgs.nixlore.dev>
References: <76969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76969#issuecomment-571168846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit! While it *does* start failing since https://github.com/NixOS/nixpkgs/pull/75031, the actual mistake is not in that PR, it merely exposes it. In that PR I'm mentioning:

> - [x] Made sure that this change doesn't introduce weird derivation changes (specifically the commit about submodule packing) -> It *does*, but nothing significant, only value ordering in lists for the same priority, which is arbitrary anyways

And that is indeed what happened for dhcpcd: the ordering of packages in `services.dhcpcd.path` (which was never fully specified) was changed such that the default systemd packages in https://github.com/NixOS/nixpkgs/blob/00c813a63628a6bbc315f08687c55a5fb5fa1c91/nixos/modules/system/boot/systemd.nix#L242-L249 newly come *before* the packages dhcpcd adds in https://github.com/NixOS/nixpkgs/blob/00c813a63628a6bbc315f08687c55a5fb5fa1c91/nixos/modules/services/networking/dhcpcd.nix#L173

However for dhcpcd that's a problem, because both `pkgs.systemd` and `pkgs.openresolv` provide a `resolvconf` binary! So this means that dhcpcd will end up using the one from systemd instead of the one from openresolv, leading to this failure.

I'll submit a PR that fixes this by explicitly putting systemd's packages after others.
