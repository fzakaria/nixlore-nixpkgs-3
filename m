From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: prevent systemd from changing MAC address
Date: Tue, 10 Mar 2020 22:48:20 +0000
Message-ID: <77405.c597357774@nixpkgs.nixlore.dev>
In-Reply-To: <77405@nixpkgs.nixlore.dev>
References: <77405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77405#issuecomment-597357774
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh - this really should have gone to `systemd.network.links.zerotier`.

Only creating these `.link` files is a bug - `.link` files are parsed by udev - even with `networkd` not being enabled.

Can you create a follow-up PR fixing that behaviour in `systemd.network.link.<name>` - we should also add it to the 20.03 release notes.
