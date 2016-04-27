From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 06:19:27 +0000
Message-ID: <14994.c214981668@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214981668
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We basically have the following options when it comes to services and readiness:
1. Socket activation
2. Readiness signalling via `sd_notify`
3. Readiness signalling by taking a dbus `BusName`
4. Double forking, where the `forking` only happens when init is done
5. `simple` services where we don't care about state

Of those 5 options only the first is guaranteed to work as the kernel will buffer connections to the socket.

Options 2 and 3 will indicate the service is up, but will not make a difference if the service goes down.

Option 4 _may_ only continue if the service is up, but there are no guarantees.

Option 5 - whatever basically.

But the only time this actually makes a difference in the way things are currently implemented is during startup. If a dependent service goes down, anything depending on that STILL needs to handle that situation.

So us adding `ExecStartPost` only deals with with startup scenario anyway, which is why I find the whole ordeal a little pointless.
