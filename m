From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Sun, 28 Jan 2018 18:42:55 +0000
Message-ID: <34331.c361085319@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#issuecomment-361085319
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing networkd in the last few weeks and have a problem with this change and the way networkd is currently integrated into NixOS. If general DHCP (`networking.useDHCP`) is enabled, all interfaces are matched in the main network unit and will be configured with DHCP. If only one interface can't be configured via DHCP `network-online.target` will never be reached. This is even the case when one interface is configured statically.

I think we should rather fix our networkd integration than adding this change prematurely and thus possibly break sshd for regular networkd users.

EDIT: This is also the case if networkd is not used. If there is no DHCP available even though some interfaces are statically configured => no `network-online.target` => no sshd.
