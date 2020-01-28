From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Tue, 28 Jan 2020 21:21:13 +0000
Message-ID: <78628.c579461836@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579461836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, if it would make it more difficult to give kresd read access to ACME certs, I don't think we want to go that way. So I'll get new fixed IDs, I suppose.


There should be no "user data" in the cache directory.  I know we don't precisely follow FHS or similar, but still.
> `/var/cache/` Flushing this directory should have no effect on operation of programs, except for increased runtimes necessary to rebuild these caches.

Still, if there are any doubts, not touching the old cache is the easiest approach.
