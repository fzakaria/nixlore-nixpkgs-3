From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Wed, 29 Jan 2020 10:07:21 +0000
Message-ID: <78628.c579683972@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579683972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, if it would make it more difficult to give kresd read access to ACME certs, I don't think we want to go that way. So I'll get new fixed IDs, I suppose.
> 

The IDs don't need to be fixed. They can also be allocated at activation time, however a user/group name should be allocated for `chown()` to work.

> There should be no "user data" in the cache directory. I know we don't precisely follow FHS or similar, but still.
> 
> > `/var/cache/` Flushing this directory should have no effect on operation of programs, except for increased runtimes necessary to rebuild these caches.
> 
> Still, if there are any doubts, not touching the old cache is the easiest approach.

Looks fine, I would just add a comment when to remove these tmpfile rules. For example NixOS 21.09.
