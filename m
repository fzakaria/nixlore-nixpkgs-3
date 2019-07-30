From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Tue, 30 Jul 2019 07:26:01 +0000
Message-ID: <62864.c516299146@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-516299146
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote my own module just a couple of days ago, but this one looks promising as well.
For reference, this is mine, maybe you'll find some things for yours: https://gist.github.com/dasJ/405e71ebf85a6f2b92b8d6dd856db907

Some things I found useful was giving `CAP_NET_BIND_SERVICE` if the ident service is needed, as well as instead of defauling the database URI, always adding it into the config attrset because everybody needs to add these options anyway (but this is probably a matter of taste).
I don't see any reason for the `serviceDependencies`, because one could just use `systemd.services.<name?>.after` and `wants`.

Autogenerating the registration (L68) and giving it to the matrix group if it exists (L73) is probably a matter of taste.
What you should really take a look at is the systemd sandboxing stuff (L84…).
My bridge is currently running with these sandboxing options, so they should be safe to use.
I just saw I forgot `ProtectSystem=strict` and `PrivateTmp=true` because it was running as dynamic user previously (but it seems you had the same problems with that).
