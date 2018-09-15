From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Sat, 15 Sep 2018 11:36:47 +0000
Message-ID: <46443.c421555386@nixpkgs.nixlore.dev>
In-Reply-To: <46443@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#issuecomment-421555386
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miniupnp Thank you for pushing me in the right direction. I wasn't aware of the `-d` option and found out the problem (amongst others) was that it couldn't determine its external IP address (which is likely because it's inside of a sandbox environment). I set the external address in the configuration and now the upnp test is working correctly!

Next up is the bittorrent test, where I was initially working on ;).
