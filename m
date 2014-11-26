From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] systemd: Add ability to define networks
Date: Wed, 26 Nov 2014 23:12:24 +0000
Message-ID: <5043.c64724235@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043#issuecomment-64724235
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status Updates:
- ~~There is no integration with resolvconf yet~~ I've worked around this in a somewhat sensible way.
- SIT configuration in systemd is a bit lacking since networkd requires local addresses to be set.
- ~~The MTU and MACAddress cannot be set with the interface name alone.~~
- ~~Add tests for both versions of networking.~~
- Ip addresses managed by networkd are not removed when doing a `nixos-rebuild switch`.
- resolving myhostname is broken when using networkd.
