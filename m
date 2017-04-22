From: "vegai" <vegai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Sat, 22 Apr 2017 12:54:29 +0000
Message-ID: <24433.c296371344@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-296371344
X-GitHub-Login: vegai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the culprit could be one of the other components in the network, too? The DNS query gets forwarded from a router to the modem, and then to the ISP, and who knows what they do to it before handing it over to the authorities automatically? Every one of those nodes need to support it well, right?

The default is fine; I have no trouble with breaking things when they deserve to. But perhaps include a single-line comment in the generated configuration.nix about it, since this is such a potential breaker and people will be confused about it.
