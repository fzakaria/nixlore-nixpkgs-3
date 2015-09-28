From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Mon, 28 Sep 2015 13:52:31 +0000
Message-ID: <10101.c143749241@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-143749241
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`net.ipv4.conf.default.rp_filter = 1` only has an effect on interfaces that are discovered _after_ setting it. Directly setting an interface or the `all` interface will probably have the same effect as this firewall rule.

also: there is no ipv6 equivalent to this sysctl, which is why using the firewall rule is preferred.

IMHO the solution would be to set `networking.firewall.checkReversePath = false` on DHCP _server_ machines. Running a DHCP server is a special case and probably needs some security-attention, like setting up the firewall manually.

Another solution would be to have an extra set of matchers in the `raw` table to give certain TCP/UDP ports free passage through the rpfilter, but that is probably too complicated/fine-grained.
