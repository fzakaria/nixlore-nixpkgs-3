From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 11 Feb 2017 13:26:12 +0000
Message-ID: <22637.c279143681@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-279143681
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry: what is it exactly that you are not satisfied with, regarding how this is configured? This is quite similar to how `cjdroute.conf` is actually configured in upstream `cjdns`.

If the problem is that `UDPInterfaces`/`ETHInterfaces` is now a list of attribute sets (which, admittedly, could be confusing for some people), perhaps I could change this PR to maintain the old `UPDInterface`/`ETHInterface` config options, and instead add 2 new options: `extraUDPInterfaces` and `extraETHInterfaces`, which would be (empty be default) lists, and which almost nobody would need to set (unless more than one interface of the same type is needed).

I guess this could simplify the configuration a bit, be a bit more similar to how other NixOS services are configured, while still allowing more complex configs. I think the main downside would be that `man configuration.nix` would have some duplicate documentation (identical for `UDPInterface` and `extraUDPInterfaces`, for instance).
