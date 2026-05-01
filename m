From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking NAT is not working with firewall enabled
Date: Fri, 01 May 2026 00:45:42 +0000
Message-ID: <33030.c4357141652@nixpkgs.nixlore.dev>
In-Reply-To: <33030@nixpkgs.nixlore.dev>
References: <33030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33030#issuecomment-4357141652
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be resolved in current nixpkgs. The NAT module now installs its own `nixos-filter-forward` chain hooked into `FORWARD` (see `nixos/modules/services/networking/nat-iptables.nix` and `nat-nftables.nix`), explicitly accepting traffic from `internalIPs`/`internalInterfaces` to the `externalInterface` plus `ESTABLISHED,RELATED` return traffic, so NAT works alongside the firewall's default-drop forward policy. Commit 46b2df60a542 was the explicit fix, with nftables parity in a43c7b2a70da.

Closing as stale — please comment if anyone is still hitting this on a recent channel and we'll reopen.
