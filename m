From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Wed, 08 Nov 2017 04:45:09 +0000
Message-ID: <31250.c342709584@nixpkgs.nixlore.dev>
In-Reply-To: <31250@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#issuecomment-342709584
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'd advise _against_ using `wg-quick`. Baking wg(8), not wg-quick(8), directly into your network management tool is how wireguard was meant to be used. 

This code needs my copyright line and license re-added, however, since a lot of that is very clearly copy and pasted.

Also, it's not okay to ship distro-specific tools that use the `wg-` prefix namespace. This will likely clash with upstream. Instead, call your utility something like: `nixos-set-wg-default-route` -- long, descriptive, distro-specific.
