From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.proxyARP doesn't enable IPv4 forwarding
Date: Sun, 02 Jun 2019 19:32:32 +0000
Message-ID: <62339.c498058860@nixpkgs.nixlore.dev>
In-Reply-To: <62339@nixpkgs.nixlore.dev>
References: <62339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62339#issuecomment-498058860
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be interesting to know the reason behind removing this in the first place.

I'm pretty sure that it was removed accidentally (59f512ef7d2137586330f2cabffc41a70f4f0346 was a pretty big change, which can be difficult to review properly).

> b250ac9 seems to state that the intention of this commit seems to have been to remove non-existent sysctl options, but net.ipv4.conf.all_forwarding clearly exists as sysctl option, so maybe something is going on here, that I'm not seeing at the moment.

There was a minor typo in there that is unfortunately pretty easy to miss but very important. The correct kernel parameter is `net.ipv4.conf.all.forwarding` (vs. `net.ipv4.conf.all_forwarding` with an underscore instead of a dot).

Feel free to make a PR to fix this (i.e. enabling IPv4 forwarding and `proxy_ndp` for IPv6, instead of `proxy_arp`), if you have time (if you don't have time for it I can probably do this in a few days, but unfortunately I cannot test this probably at the moment).
