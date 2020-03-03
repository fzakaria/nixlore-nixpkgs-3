From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsasl: don't check on linux either
Date: Tue, 03 Mar 2020 09:32:15 +0000
Message-ID: <81531.c593853565@nixpkgs.nixlore.dev>
In-Reply-To: <81531@nixpkgs.nixlore.dev>
References: <81531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81531#issuecomment-593853565
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution to the segfault is to do this before running the test:
```
export LOCALDOMAIN="foo.bar.baz"
```

[res_init(3)](https://linux.die.net/man/3/res_init) " reads the configuration files (see resolv.conf(5)) to get the default domain name, search order and name server address(es). If no server is given, the local host is tried. If no domain is given, that associated with the local host is used. It can be overridden with the environment variable LOCALDOMAIN. res_init() is normally executed by the first call to one of the other functions."

The krb5 lib [calls](https://github.com/krb5/krb5/blob/996353767fe8afa7f67a3b5b465e4d70e18bad7c/src/lib/krb5/os/dnsglue.c#L92) res_ninit(3) and [uses](https://github.com/krb5/krb5/blob/996353767fe8afa7f67a3b5b465e4d70e18bad7c/src/lib/krb5/os/dnsglue.c#L94) the unchecked result as an argument to strdup(3).

The whole process happens within  the k5_primary_domain function: https://github.com/krb5/krb5/blob/996353767fe8afa7f67a3b5b465e4d70e18bGad7c/src/lib/krb5/os/dnsglue.c#L92

I believe (given how recent that code is) that it is probably a bug in the kerberos library when executed in a very thing environment, like our build sandbox.
