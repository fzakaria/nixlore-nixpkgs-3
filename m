From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useNetworkd overwrites gateway if ipv4 and ipv6 are both specified
Date: Fri, 17 Feb 2017 12:47:31 +0000
Message-ID: <19620.c280640126@nixpkgs.nixlore.dev>
In-Reply-To: <19620@nixpkgs.nixlore.dev>
References: <19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19620#issuecomment-280640126
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue. I fixed it by setting the gateway list manually:

```nix
systemd.network.networks."40-eth0".gateway = ["my-ip6-gateway" "my-ip4-gateway"];
```

This works although it's pretty ugly.
