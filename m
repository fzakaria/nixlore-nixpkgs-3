From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Tue, 28 Jan 2020 21:11:58 +0000
Message-ID: <78628.c579457942@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579457942
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * user+group: drop the current IDs?  And either assign now ones or migrate to that "dynamic" scheme of systemd?  (I'm not aware of a good way of renaming them, but I haven't looked much.)

knot-resolver looks like a good candidate for `DynamicUser` except that users might need a user/group in case certificates are generated via the acme module for chowning them (or any other secret managed by nixops/krops). It is not possible right now to rename uid/gids, however old ids just get recycled eventually.

> 
>     * cache directory: the old one will just be left rotting, I guess?  I consider instead adding tmpfiles spec that removes the old one.

I fear that deleting user data causes more harm than it helps. I would just leave it as it is.
