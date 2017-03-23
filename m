From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Thu, 23 Mar 2017 22:46:30 +0000
Message-ID: <24250.c288883481@nixpkgs.nixlore.dev>
In-Reply-To: <24250@nixpkgs.nixlore.dev>
References: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250#issuecomment-288883481
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep:

in `configure` in the gnu sources
```
1985:localstatedir='${prefix}/var'
```

and `locate/Makefile.am`
```
4:LOCATE_DB = $(localstatedir)/locatedb
```
`nix` will rewrite `prefix` to a path in the `nix` store.

So that's the cause of the `updatedb` script looking like it does - now to decide what we ought to do with it. Not a heavy user of `locate` - looking around it looks like it would be sufficient for this to work as `root`, with normal users using the `-o` switch? Happy to be told otherwise :smile:.

Also, this ought to work nicely when running alongside the systemd service which periodically updates the database, if it's running.

Current thought is to add this as a field to `default.nix` which defaults to `/var/cache`. This should work with the `systemd` service, and can be overridden in other systems if it doesn't play nice.
