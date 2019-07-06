From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Sat, 06 Jul 2019 17:36:56 +0000
Message-ID: <64268.c508942497@nixpkgs.nixlore.dev>
In-Reply-To: <64268@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#issuecomment-508942497
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running `nixos/tests/ldap.nix` and my patches break that test somehow. :frowning_face: So let's not merge this yet.

Those tests didn't instantiate at all on master; I've submitted a fix for that in #64387. But after fixing that, those tests all pass on master but two of them fail on my branch. In particular, running this in the test driver:

```perl
print($client2->execute('id -u test-ldap-user'))
```

returns:

```
client2: running command: id -u test-ldap-user
client2# id: ‘test-ldap-user’: no such user
client2: exit status 1
(0.01 seconds)
```

So the client configuration where `users.ldap.daemon.enable = false` doesn't manage to look up a passwd entry that's in LDAP, but the client where the LDAP daemon is enabled succeeds.

The `LD_LIBRARY_PATH` for client2's `nscd` looks okay to me:

```
> print($client2->execute('xargs -n1 -0a /proc/$(pgrep nscd)/environ | grep LD_LIBRARY_PATH'))
...
LD_LIBRARY_PATH=/nix/store/hach8csknszq07jfv8bdgqhgwmj7bcz7-systemd-242/lib:/nix/store/glbcpzjy98dmafzaws3wyhysns85y1x1-nss_ldap-265/lib
```

So I'm... puzzled.
