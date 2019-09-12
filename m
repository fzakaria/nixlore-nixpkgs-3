From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Thu, 12 Sep 2019 01:49:04 +0000
Message-ID: <68498.c530630970@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-530630970
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably valid to have multiple addresses?

According to the [DBUS specification on server addresses](https://dbus.freedesktop.org/doc/dbus-specification.html#addresses):

> Server addresses consist of a transport name followed by a colon, and then an optional, comma-separated list of keys and values in the form key=value. Each value is escaped.

> When connecting to a server, multiple server addresses can be separated by a semi-colon. The library will then try to connect to the first address and if that fails, it'll try to connect to the next one specified, and so forth.

But it's not totally clear to me from the spec whether the environment variable `DBUS_SESSION_BUS_ADDRESS` should contain only a single address. It says:

> The address of the login session message bus is given in the DBUS_SESSION_BUS_ADDRESS environment variable.

But nothing that I saw really clarifies whether a semi-colon-separated list **is** a kind of address, and so can be stored in `DBUS_SESSION_BUS_ADDRESS`, or whether they mean that an address is only singular so that's all that should be expected in `DBUS_SESSION_BUS_ADDRESS` but you can pass a list of addresses to the library (obtained from somewhere else?).

The haskell `dbus` package seems to take the latter interpretation; it contains separate internal functions for parsing a single address and for parsing a list of addresses, and uses the singular version in its `connectSession` function. I believe that's why taffybar is dying.

The patch @samdoshi linked looks like it gets past the problem by just taking the first address, which raises the question about what's changed that Nixos is now providing 2 of them (I confirmed by launching the old generation prior to taffybar breaking that we used to get only one). Is it actually correct for an application to only connect to the first address and ignore the second? If so, why do we even have the second address?
