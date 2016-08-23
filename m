From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 23 Aug 2016 13:16:53 +0000
Message-ID: <17933.c241726590@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-241726590
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix expression language is not really a general purpose language and doing a such thing programmatically could end in a little complicated an bloated code. For the moment I chose the easy alternative to add an extraRoutes option so the user can setup the extra routes they need.

This is completely unacceptable. Remove this option immediately. It's not okay, complicates things, and makes no sense.

If you can't do any real computation in the language, just add all the allowed-ips as routes. This is equally as valid and the linux routing table will sort things out for you. I don't know this language, but something like this should do:

foreach peer in values.peers:
            ${concatStrings (map (ip: ''
            ip route add ${ip} dev ${name}
            '') peer.allowed-ips)}
