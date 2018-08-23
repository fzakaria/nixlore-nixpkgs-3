From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Thu, 23 Aug 2018 17:02:00 +0000
Message-ID: <45392.c415493216@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-415493216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, networkd will overwrite the key whenever it configures an interface https://github.com/systemd/systemd/blob/master/src/network/netdev/wireguard.c#L69

The only way this could be prevented would be to create an .netdev unit that has the private key included.
I think we should at least merge `nixos/modules/system/boot/networkd.nix` since they are independent from the module, I have no idea how to cleanly combine privateKeyFile and networkd module.
