From: "blaxill" <blaxill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Sun, 18 Nov 2018 23:53:53 +0000
Message-ID: <50641.c439737732@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#issuecomment-439737732
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unfamiliar with the nix language, but wouldn't this cause an entry "default" under network.interfaces.* ? That was the previous behavior (and along with the filtering `${optionalString (iface != "default") `), but since I moved the global rules out, creating a default interface would duplicate the iptables rules.

I've verified the correct iptables are generated with this patch.
