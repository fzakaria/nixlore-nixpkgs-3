From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add warning if work fail2ban without firewall
Date: Tue, 17 Mar 2020 23:21:58 +0000
Message-ID: <82801.c600347038@nixpkgs.nixlore.dev>
In-Reply-To: <82801@nixpkgs.nixlore.dev>
References: <82801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82801#issuecomment-600347038
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, #41422 is already fixed by PR #67931, and this assertion is not required anymore. 

It is probably a rare use-case to use fail2ban without `iptables` (and thus in turn without  `networking.firewall`), e.g. for plain logging purposes or with other actions like `nftables-allports`, `shorewall` or `cloudflare` (which are all alternative firewalls/approaches), but merging this PR would prohibit these usecases.

In my opinion, it would make more sense as a warning or info, e.g. with [`lib.warn`](https://github.com/NixOS/nixpkgs/blob/master/lib/trivial.nix#L299). That way, uses who do not know about this interaction are warned, while the warning/info can be ignored when everything is fine.
