From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Wed, 27 Jun 2018 17:06:42 +0000
Message-ID: <35395.c400758752@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-400758752
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you actually mean evaluation time, or build time?

Sorry, build time. Will update the description.

> Note BTW that build-time configuration file checks often break if they refer to directories or users that don't exist yet. E.g. httpd -t fails if the user account mentioned in User doesn't exist yet.

> And dns or hostnames in case of nginx. This could work in special cases, if the user takes care of it, but not in general. In other words, I could imagine an optional function that takes the configuration as input and returns a new store paths while checking the syntax - users would have to enable this feature and it would be required to disable sandboxes for this to work.

Good points. Let's make it optional then.

I also found that nginx supports two kinds of validity checks:

```
# /nix/store/rzssgadfwrsbclpksvcy1zx39m50ry7r-nginx-1.12.2/bin/nginx -t -c /nix/store/lk94mvs3pv1ns9qv7zg0fhm07c7sic25-nginx.conf
nginx: [alert] could not open error log file: open() "/nix/store/rzssgadfwrsbclpksvcy1zx39m50ry7r-nginx-1.12.2/logs/error.log" failed (30: Read-only file system)
nginx: the configuration file /nix/store/lk94mvs3pv1ns9qv7zg0fhm07c7sic25-nginx.conf syntax is ok
2018/06/27 17:03:54 [emerg] 31414#31414: open() "/nix/store/rzssgadfwrsbclpksvcy1zx39m50ry7r-nginx-1.12.2/logs/nginx.pid" failed (30: Read-only file system)
nginx: configuration file /nix/store/lk94mvs3pv1ns9qv7zg0fhm07c7sic25-nginx.conf test failed
```

Notice how it does do syntax checks (`syntax is ok`), and configuration sensibleness checks (`test failed`).

Also funny how without further configuration it seems to think `error.log` and `nginx.pid` are supposed to be in the nix store (of course that can't work).
