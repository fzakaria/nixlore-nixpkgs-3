From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 19:50:45 +0000
Message-ID: <83474.c615434595@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615434595
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this workaround is only useful in the case where you're running a local DNS proxy or recursive resolver; if you're running an authoritative DNS server that you want to be accessible from other hosts, then this solution doesn't work, since there's a fundamental clash on external port 53; your only options then are to have them listen on different IP addresses, or running the acme-dns server on loopback and delegating/forwarding a zone to it (like the acme-dns test does with CoreDNS).

That said, I agree it'd be nice to have it documented somewhere; I was hoping it could be integrated into the NixOS `dnscrypt-proxy2` module somehow to reliably set up local DNS regardless of what you're running on port 53, but ran into issues I don't quite remember when trying to universalize the setup to the extent that it could be upstreamed. Looking for somewhere to document it on the wiki, the [DNSCrypt](https://nixos.wiki/wiki/DNSCrypt) article uses the old, unmaintained version of dnscrypt-proxy, and the [DNS over TLS](https://nixos.wiki/wiki/DNS_over_TLS) article recommends the [security tire fire](https://twitter.com/FiloSottile/status/1235044425509810176) that is dnsmasq... looks like I have an article to write :)

Edit: Now documented at https://nixos.wiki/wiki/Encrypted_DNS.
