From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Thu, 03 Jan 2019 03:54:39 +0000
Message-ID: <52411.c451050773@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-451050773
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The WireGuard interfaces should be created in the namespace with internet connectivity (e.g. the namespace with physical interfaces), and then moved into the namespace with no interfaces (other than loopback). The [netns article](https://www.wireguard.com/netns/) explains how to create a new namespace, move physical interfaces there, reconfigure them (because they lose their settings when they are moved), create a wireguard interface in that new namespace, and then move it into the original namespace. The intended benefit of this scheme is that it makes wireguard available to all applications running in the original namespace, but this includes Systemd and NetworkManager who manage them and the downside is the ensuing difficulty of configuring the physical interfaces after the move. I have shown a NixOS config that avoids this difficulty, but requires you to list the desktop and other services that you want to run over the VPN.
