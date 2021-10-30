From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: better support non-anonymous services
Date: Sat, 30 Oct 2021 16:56:54 +0000
Message-ID: <48625.c955477649@nixpkgs.nixlore.dev>
In-Reply-To: <48625@nixpkgs.nixlore.dev>
References: <48625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48625#issuecomment-955477649
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One tor daemon could run in a nixos container with port forwarding.

sounds too complicated ...

the non-anonymous tor daemon is not listening (`SocksPort 0`)
but needs to connect to local servers (http server, etc)

it just needs a separate `DataDirectory`, for example `/var/lib/tor_insecure`
and `HiddenServiceDir /var/lib/tor_insecure/onion/service-name`

to clarify, the "insecure" mode of tor is useful for NAT punching

* [Non Anonymous Onion Encryption and NAT Traversal](https://www.whonix.org/wiki/Non_Anonymous_Onion_Encryption_and_NAT_Traversal)
* [Can NAT traversal be Tor's killer feature?](https://news.ycombinator.com/item?id=12230897)
* [Direct onion services over Tor](https://lwn.net/Articles/640295/)
