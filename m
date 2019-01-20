From: "nzhang-zh" <nzhang-zh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Sun, 20 Jan 2019 13:30:55 +0000
Message-ID: <51258.c455866808@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-455866808
X-GitHub-Login: nzhang-zh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to route (almost) all traffic, by either
- excluding the server endpoint ip from `peers.*.allowedIPs`,

or
- running `ip route add <server_endpoint_ip> via <gateway_ip> dev <interface>` after wg interface is brought up
