From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] systemd: Add ability to define networks
Date: Mon, 24 Nov 2014 23:36:43 +0000
Message-ID: <5043.c64285445@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043#issuecomment-64285445
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have a couple odd problems with translating the current networking rules to networkd:
- There is no proper integration with resolvconf yet but I've worked around this in a somewhat sensible way.
- SIT configuration is a bit lacking since networkd requires local addresses to be set.
- ~~The MTU and MACAddress cannot be set with the interface name alone.~~
- Add tests for both versions of networking.
- Ip addresses managed by networkd are not removed when doing a `nixos-rebuild switch`.
