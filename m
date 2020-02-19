From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 19 Feb 2020 00:58:24 +0000
Message-ID: <51258.c587980887@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-587980887
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @johnae, interesting solution - is there a benefit to your `netns-exec` over using `ip netns exec`?

I arrived at a similar solution by taking the existing, (seemingly complete or abandoned) [`wg-netns`](https://github.com/PeterCxy/wg-netns) project and [creating my own `wg-netns` fork that works with NixOS and warns against a couple common sources of DNS leaks](https://github.com/colemickens/wg-netns). It uses `ip netns exec` underneath, but achieves a similar effect as you've described - I'm left with a tmux session (easily changed to `sway` or whatever) that is running in a netns with only `lo`/`wg0` inside.
