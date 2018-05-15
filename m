From: "euantorano" <euantorano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 21:19:24 +0000
Message-ID: <40556.c389317031@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389317031
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like most of the failures are related to missing binaries:

- `/usr/bin/env`
- `/bin/sleep`

There's also an interesting one relating to boehm GC:

```
could not load: libgc.so.1
compile with -d:nimDebugDlOpen for more information
```

I'm going to mention this in the Nim IRC channel and see if anybody has any ideas about the above and some of the other issues (such as `cannot open 'jester'`).
