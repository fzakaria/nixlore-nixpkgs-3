From: "zhangyoufu" <zhangyoufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Fri, 03 Aug 2018 02:30:40 +0000
Message-ID: <44347.c410125698@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-410125698
X-GitHub-Login: zhangyoufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is a hack. And there're `|| true` hacks all around in `network-interfaces-scripted.nix`.

In my opinion, a solution would require moving to networkd or a sophisticated refactoring of scripted networking, which is not possible in near future.

Consider #28620 has a `severity: blocker` label, one more hack inside scripted networking should be acceptable.
