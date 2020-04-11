From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Sat, 11 Apr 2020 08:38:24 +0000
Message-ID: <43607.c612367840@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-612367840
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic user lookup seems to work here:

```
systemd-run --pty --property=Type=oneshot --property=DynamicUser=yes id                                                        
Running as unit: run-u6172.service
Press ^] three times within 1s to disconnect TTY.
uid=64124(run-u6172) gid=64124(run-u6172) groups=64124(run-u6172)
```

I can also look up the user with `getent passwd $uid` while the command is running - as an example, take a look at the owner of `/proc/$(pidof nscd)` - it's nscd, even though `getent passwd` doesn't show that user. That's probably expected and fine - thinking of non-local users, you probably can't get a listing of all users via that as well.

So I think it's safe to say custom NSS modules should work (as `nss-systemd` is such a module) - so I'd need a reproducer of the winbind issue to investigate here.
