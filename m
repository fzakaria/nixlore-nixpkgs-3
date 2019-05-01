From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 01 May 2019 20:08:43 +0000
Message-ID: <53043.c488400188@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-488400188
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module description _could_ indicate that additional firewall config is needed.
> BTW I have not tested wg but I'm not sure I see why wg marks are not considered valid marks. Does setting `checkReversePath` to loose change anything?

The reason it is not considered a valid mark is because we receive a packet from the network without a mark but sent the response with a mark because wg-quick uses firewall marks only for outgoing packages because it makes it really easy to bypass the default routing table.
It needs to bypass the default routing table because you can configure wireguard to be your default route. In this case, all outgoing packets would use the wireguard default route except the ones with the firewall mark.

However this causes us to use a different return path from the perspective of rp_filter, which considers (incoming, nomark) and (outgoing, mark) as two different paths as long as --validmark is set. And if it considers these to be two different paths, it will drop the packets.
