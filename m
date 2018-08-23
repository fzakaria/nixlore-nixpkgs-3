From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Thu, 23 Aug 2018 16:49:42 +0000
Message-ID: <45392.c415488137@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-415488137
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits have been fix up to use systemd.network.enable and keep the DEVICE env. variable in the unit...

I've noticed that the unit is not reloaded when the device is reconfigured with networkd. The privateKey is not set anymore on the wireguard link after "systemctl restart system-networkd".
Ideas how to fix it?
