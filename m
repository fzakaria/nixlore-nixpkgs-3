From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Thu, 24 Aug 2017 11:32:15 +0000
Message-ID: <28522.c324609783@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522#issuecomment-324609783
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree. But maybe I misunderstand `man tor`. Feel free to correct.

Jörg Thalheim <notifications@github.com> writes:

> The current documentation is misleading, since both ports `9050` and
> `9063` will have `IsolateClientAddr` enabled. The tor project does not
> recommend to disable it:
> https://www.torproject.org/docs/tor-manual.html.en

> An alternative would be to completely remove the option
> `services.tor.client.enable` and
> `services.tor.socksListenAddressFaster`.

Before

    SOCKSPort ${cfg.client.socksListenAddress} IsolateDestAddr
    SOCKSPort ${cfg.client.socksListenAddressFaster}

from man tor:

    IsolateDestAddr
        Don’t share circuits with streams targeting a different destination address.

After

    SOCKSPort ${cfg.client.socksListenAddress}
    SOCKSPort ${cfg.client.socksListenAddressFaster} NoIsolateClientAddr

from man tor:

    IsolateClientAddr
        Don’t share circuits with streams from a different client address. (On by default and strongly recommended when supported; you can disable it with NoIsolateClientAddr. Unsupported and
        force-disabled when using Unix domain sockets.)

AFAIK tor works like this:

client (localhost)            ---\                                                          / (example.com) destination
                              ---|--- tor daemon --- guard --- other tor relays --- exit ---| (example.net) destination
client (other PC in your LAN) ---/                                                          \ (example.org) destination

I.e. "client address" is different IPs that connect to your tor daemon,
"destination" is where you connect.

By default tor isolates client streams from each other, but every client
gets a single exit node to work with.

Current NixOS config also isolates by destination address by default
except for`*Faster` port. That is, different client streams get their
own exit nodes if they connects to different hosts.

Which means that your browser connected via `*Faster` port connects to
the rest of the Net from a single exit node (until you request a new
circuit or after 10 minute timeout), but any other programs that use
`torsocks` (not `torsocks-faster`) get isolated from your browser
session and from each other if they connect to different destination
hosts.

This is a very useful behavior.

The new config removes that usefulness and stops isolating clients on
`*Faster` port. I don't understand what is the point.
