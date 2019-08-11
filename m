From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sun, 11 Aug 2019 02:48:52 +0000
Message-ID: <62864.c520195454@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-520195454
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some things I found useful was giving `CAP_NET_BIND_SERVICE` if the ident service is needed

The service is now given that capability if the ident server is enabled on a port that requires it.

> as well as instead of defauling the database URI, always adding it into the config attrset because everybody needs to add these options anyway (but this is probably a matter of taste).

It's already done :)

> I don't see any reason for the `serviceDependencies`, because one could just use `systemd.services.<name?>.after` and `wants`.

IMO this allows for greater discoverability, hinting the user when looking at the documentation.

> Autogenerating the registration (L68) and giving it to the matrix group if it exists (L73) is probably a matter of taste.

This is tricky when the appservice isn't running on the same machine as the homeserver as the token would be overwritten every time anything in the configuration has changed.
Only re-generating the registration file if it doesn't already exist like in the linked gist would also be a problem if some parameter requires the registration file to be rewritten.

I'd leave the user manually manage that registration file instead as some explicit intervention would  be required anyway.

> What you should really take a look at is the systemd sandboxing stuff (L84…).
> My bridge is currently running with these sandboxing options, so they should be safe to use.
> I just saw I forgot `ProtectSystem=strict` and `PrivateTmp=true` because it was running as dynamic user previously (but it seems you had the same problems with that).

I've added those options.
I think that other modules might benefit from those as their use seems to be recommended in the systemd documentation.
