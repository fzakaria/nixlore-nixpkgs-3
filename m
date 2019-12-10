From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Tue, 10 Dec 2019 21:09:50 +0000
Message-ID: <75103.c564259443@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-564259443
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli With the current released version, it would work fine. The only annoyance is that after starting, it would call [setUserID](http://hackage.haskell.org/package/unix-2.7.2.2/docs/System-Posix-User.html#v:setUserID) to switch to the uid of `cfg.user` which it already has been started as. This just does nothing, as `spacecookie` is already running as `cfg.user`. 

A NixOS test is a great idea though, I'll look into it.

The problem is not setting up the socket *in* the services, but letting systemd set it up. Spacecookie launch can together with systemd be set up like this:

1. `spacecookie.socket` is started. Systemd sets up an `AF_INET6` socket and listens on a port.
2. `spacecookie.service` is started and requests the socket from systemd.

With `DynamicUser=true` this leads to the problem, that the dynamic user hasn't yet been created when `spacecookie.socket` is set up, since the user is bound to `spacecookie.service` which is started after that.

From checking [Lennart Poettering's blog post on the topic](http://0pointer.net/blog/dynamic-users-with-systemd.html) and checking the `systemd.socket` man page, it seems it only works with default `SocketMode` of `0666`, so the dynamic user can access the socket later, but I don't think that's a good idea.

We could also ditch the `spacecookie.socket` unit, but then we'd have to start `spacecookie` as root, so it can bind on port 70, and rely on it calling setuid.
